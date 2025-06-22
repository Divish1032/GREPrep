import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../constants/colors.dart';
import '../../routes/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;
  bool _isSocialSignInLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    context.read<AuthBloc>().add(
      AuthSignUpWithEmailPasswordRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isSocialSignInLoading = true);
    context.read<AuthBloc>().add(AuthSignInWithGoogleRequested());
  }

  Future<void> _signInWithApple() async {
    setState(() => _isSocialSignInLoading = true);
    context.read<AuthBloc>().add(AuthSignInWithAppleRequested());
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            if (state.profileIncomplete) {
              Get.offAllNamed(Routes.profileCompletion);
            } else {
              Get.offAllNamed(Routes.home);
            }
          } else if (state is AuthFailure) {
            setState(() {
              _isLoading = false;
              _isSocialSignInLoading = false;
            });
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Stack(
          children: [
            Scaffold(
              backgroundColor:
                  Get.isDarkMode ? AppColors.bgDark : AppColors.bgLight,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(size.width * 0.04),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/gre_vibe.png',
                          height: size.height * 0.12,
                        ),
                        SizedBox(height: size.height * 0.06),
                        Text(
                          'signup_title'.tr,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color:
                                Get.isDarkMode
                                    ? Colors.white
                                    : AppColors.textColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: size.height * 0.01),

                        // Registration Form
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              // Email Field
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                style: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                  fontSize: 15,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'enter_email'.tr,
                                  prefixIcon: Icon(
                                    Icons.email_outlined,
                                    color:
                                        Get.isDarkMode
                                            ? Colors.grey[400]
                                            : AppColors.iconColor,
                                    size: 20,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  filled: true,
                                  fillColor:
                                      Get.isDarkMode
                                          ? AppColors.bgDarkSecondary
                                          : AppColors.primaryLightGrey,
                                  hintStyle: TextStyle(
                                    color:
                                        Get.isDarkMode
                                            ? Colors.grey[400]
                                            : AppColors.textColor,
                                    fontSize: 15,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'please_enter_email'.tr;
                                  }
                                  if (!value.contains('@')) {
                                    return 'please_enter_valid_email'.tr;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),

                              // Password Field
                              TextFormField(
                                controller: _passwordController,
                                obscureText: !_isPasswordVisible,
                                textInputAction: TextInputAction.next,

                                style: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                  fontSize: 15,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'enter_password'.tr,
                                  prefixIcon: Icon(
                                    Icons.lock_outline,
                                    color:
                                        Get.isDarkMode
                                            ? Colors.grey[400]
                                            : AppColors.iconColor,
                                    size: 20,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _isPasswordVisible
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color:
                                          Get.isDarkMode
                                              ? Colors.grey[400]
                                              : AppColors.iconColor,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _isPasswordVisible =
                                            !_isPasswordVisible;
                                      });
                                    },
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  filled: true,
                                  fillColor:
                                      Get.isDarkMode
                                          ? AppColors.bgDarkSecondary
                                          : AppColors.primaryLightGrey,
                                  hintStyle: TextStyle(
                                    color:
                                        Get.isDarkMode
                                            ? Colors.grey[400]
                                            : AppColors.textColor,
                                    fontSize: 15,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'please_enter_password'.tr;
                                  }
                                  if (value.length < 6) {
                                    return 'password_min_length'.tr;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),

                              // Confirm Password Field
                              TextFormField(
                                controller: _confirmPasswordController,
                                obscureText: !_isConfirmPasswordVisible,
                                textInputAction: TextInputAction.done,
                                style: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                  fontSize: 15,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'confirm_your_password'.tr,
                                  prefixIcon: Icon(
                                    Icons.lock_outline,
                                    size: 20,
                                    color:
                                        Get.isDarkMode
                                            ? Colors.grey[400]
                                            : AppColors.iconColor,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _isConfirmPasswordVisible
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color:
                                          Get.isDarkMode
                                              ? Colors.grey[400]
                                              : AppColors.iconColor,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _isConfirmPasswordVisible =
                                            !_isConfirmPasswordVisible;
                                      });
                                    },
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  filled: true,
                                  fillColor:
                                      Get.isDarkMode
                                          ? AppColors.bgDarkSecondary
                                          : AppColors.primaryLightGrey,
                                  hintStyle: TextStyle(
                                    color:
                                        Get.isDarkMode
                                            ? Colors.grey[400]
                                            : AppColors.textColor,
                                    fontSize: 15,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'please_confirm_password'.tr;
                                  }
                                  if (value != _passwordController.text) {
                                    return 'passwords_do_not_match'.tr;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 24),

                              // Sign Up Button
                              ElevatedButton(
                                onPressed: _isLoading ? null : _register,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 48,
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  minimumSize: const Size(double.infinity, 50),
                                ),
                                child:
                                    _isLoading
                                        ? const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  Colors.white,
                                                ),
                                          ),
                                        )
                                        : Text(
                                          'sign_up'.tr,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Or sign up with text
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color:
                                    Get.isDarkMode
                                        ? Colors.grey[800]
                                        : AppColors.borderColor,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Text(
                                'or_sign_up_with'.tr,
                                style: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.textColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color:
                                    Get.isDarkMode
                                        ? Colors.grey[800]
                                        : AppColors.borderColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Social Login Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Google
                            _SocialLoginButton(
                              icon: FontAwesomeIcons.google,
                              color: Colors.red,
                              onPressed: _signInWithGoogle,
                            ),
                            if (Platform.isIOS) ...[
                              const SizedBox(width: 24),
                              // Apple
                              _SocialLoginButton(
                                icon: FontAwesomeIcons.apple,
                                color:
                                    Get.isDarkMode
                                        ? Colors.white
                                        : Colors.black,
                                onPressed: _signInWithApple,
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: size.height * 0.032),

                        // Login Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'already_have_account'.tr,
                              style: TextStyle(
                                color:
                                    Get.isDarkMode
                                        ? Colors.grey[400]
                                        : AppColors.textColor,
                              ),
                            ),
                            InkWell(
                              onTap: () => Get.back(),
                              child: Text(
                                'sign_in'.tr,
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (_isSocialSignInLoading)
              Container(
                color: Colors.black.withOpacity(0.5),
                child: const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SocialLoginButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _SocialLoginButton({
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: Get.isDarkMode ? Colors.grey[800]! : AppColors.borderColor,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: FaIcon(icon, color: color, size: 24),
        ),
      ),
    );
  }
}
