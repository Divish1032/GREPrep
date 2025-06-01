import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../routes/app_routes.dart';
import '../../constants/string.dart';
import '../../constants/colors.dart';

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
    return BlocListener<AuthBloc, AuthState>(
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
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color:
                      Get.isDarkMode ? Colors.white : const Color(0xFF1A237E),
                ),
                onPressed: () => Get.back(),
              ),
            ),
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo
                      Image.asset('assets/images/logo.png', height: 60),
                      const SizedBox(height: 40),

                      // Title
                      Text(
                        AppStrings.signupTitle,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color:
                              Get.isDarkMode ? Colors.white : AppColors.primary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),

                      // Registration Form
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            // Email Field
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              style: TextStyle(
                                color:
                                    Get.isDarkMode
                                        ? Colors.white
                                        : Colors.black,
                              ),
                              decoration: InputDecoration(
                                labelText: AppStrings.email,
                                hintText: AppStrings.enterEmail,
                                prefixIcon: Icon(
                                  Icons.email_outlined,
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.iconColor,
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
                                labelStyle: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.textColor,
                                ),
                                hintStyle: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.textColor,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppStrings.pleaseEnterEmail;
                                }
                                if (!value.contains('@')) {
                                  return AppStrings.pleaseEnterValidEmail;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // Password Field
                            TextFormField(
                              controller: _passwordController,
                              obscureText: !_isPasswordVisible,
                              style: TextStyle(
                                color:
                                    Get.isDarkMode
                                        ? Colors.white
                                        : Colors.black,
                              ),
                              decoration: InputDecoration(
                                labelText: AppStrings.password,
                                hintText: AppStrings.enterPassword,
                                prefixIcon: Icon(
                                  Icons.lock_outline,
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.iconColor,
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
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _isPasswordVisible = !_isPasswordVisible;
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
                                labelStyle: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.textColor,
                                ),
                                hintStyle: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.textColor,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppStrings.pleaseEnterPassword;
                                }
                                if (value.length < 6) {
                                  return AppStrings.passwordMinLength;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // Confirm Password Field
                            TextFormField(
                              controller: _confirmPasswordController,
                              obscureText: !_isConfirmPasswordVisible,
                              style: TextStyle(
                                color:
                                    Get.isDarkMode
                                        ? Colors.white
                                        : Colors.black,
                              ),
                              decoration: InputDecoration(
                                labelText: AppStrings.confirmPassword,
                                hintText: AppStrings.confirmYourPassword,
                                prefixIcon: Icon(
                                  Icons.lock_outline,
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
                                labelStyle: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.textColor,
                                ),
                                hintStyle: TextStyle(
                                  color:
                                      Get.isDarkMode
                                          ? Colors.grey[400]
                                          : AppColors.textColor,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppStrings.pleaseConfirmPassword;
                                }
                                if (value != _passwordController.text) {
                                  return AppStrings.passwordsDoNotMatch;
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
                                      : const Text(
                                        AppStrings.signUp,
                                        style: TextStyle(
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
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              AppStrings.orSignUpWith,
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
                                  Get.isDarkMode ? Colors.white : Colors.black,
                              onPressed: _signInWithApple,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Login Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppStrings.alreadyHaveAccount,
                            style: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : AppColors.textColor,
                            ),
                          ),
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text(
                              AppStrings.signIn,
                              style: TextStyle(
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
