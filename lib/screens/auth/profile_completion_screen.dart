import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../constants/colors.dart';
import '../../routes/app_routes.dart';

class ProfileCompletionScreen extends StatefulWidget {
  const ProfileCompletionScreen({super.key});

  @override
  State<ProfileCompletionScreen> createState() =>
      _ProfileCompletionScreenState();
}

class _ProfileCompletionScreenState extends State<ProfileCompletionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  String? _selectedCountry;

  // int? _selectedBirthYear;
  // String? _selectedGender;
  String? _selectedNativeLanguage;
  bool _isLoading = false;

  // final List<String> _genders = [
  //   AppStrings.male,
  //   AppStrings.female,
  //   AppStrings.preferNotToSay,
  // ];
  final List<String> _languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Chinese',
    'Japanese',
    'Korean',
    'Hindi',
    'Arabic',
    'Russian',
    'Portuguese',
    'Italian',
    'Dutch',
    'Turkish',
    'Other',
  ];

  // List of countries - you might want to use a package for a complete list
  final List<String> _countries = [
    'United States',
    'United Kingdom',
    'Canada',
    'Australia',
    'India',
    'China',
    'Japan',
    'Germany',
    'France',
    'Spain',
    'Italy',
    'Brazil',
    'Mexico',
    'Russia',
    'South Korea',
    'Other',
  ];

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _submitProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        Get.offAllNamed('/login');
        return;
      }

      // Create user document
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'username': _usernameController.text.trim(),
        'country': _selectedCountry,
        'nativeLanguage': _selectedNativeLanguage,
        'isProfileCompleted': true,
      });

      Get.offAllNamed(Routes.home);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error completing profile: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _logout() {
    context.read<AuthBloc>().add(AuthSignOutRequested());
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
          if (state is Unauthenticated) {
            Get.offAllNamed(Routes.login);
          }
        },
        child: Scaffold(
          backgroundColor:
              Get.isDarkMode ? AppColors.bgDark : AppColors.bgLight,

          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _logout,
                        child: Text(
                          'logout'.tr,
                          style: TextStyle(
                            color:
                                Get.isDarkMode
                                    ? Colors.white
                                    : AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    // Logo
                    Image.asset(
                      'assets/images/gre_vibe.png',
                      height: size.height * 0.12,
                    ),
                    SizedBox(height: size.height * 0.04),

                    Text(
                      'complete_profile'.tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color:
                            Get.isDarkMode ? Colors.white : AppColors.textColor,
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),

                    // Profile Form
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // Username Field
                          TextFormField(
                            controller: _usernameController,
                            style: TextStyle(
                              color:
                                  Get.isDarkMode ? Colors.white : Colors.black,
                              fontSize: 15,
                            ),
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            decoration: InputDecoration(
                              hintText: 'enter_username'.tr,
                              prefixIcon: Icon(
                                Icons.person_outline,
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
                                return 'please_enter_username'.tr;
                              }
                              if (value.length < 3) {
                                return 'username_min_length'.tr;
                              }
                              if (value.contains(' ')) {
                                return 'username_no_spaces'.tr;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // Country Dropdown
                          DropdownButtonFormField<String>(
                            value: _selectedCountry,
                            style: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.white
                                      : AppColors.textColor,
                              fontSize: 15,
                            ),
                            decoration: InputDecoration(
                              hintText: 'select_country'.tr,
                              prefixIcon: Icon(
                                Icons.location_on_outlined,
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
                            ),
                            items:
                                _countries.map((String country) {
                                  return DropdownMenuItem<String>(
                                    value: country,
                                    child: Text(country),
                                  );
                                }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedCountry = newValue;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please_select_country'.tr;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // Birth Year Dropdown
                          // DropdownButtonFormField<int>(
                          //   value: _selectedBirthYear,
                          //   style: TextStyle(
                          //     color: Get.isDarkMode ? Colors.white : Colors.black,
                          //   ),
                          //   decoration: InputDecoration(
                          //     labelText: AppStrings.birthYear,
                          //     hintText: AppStrings.selectBirthYear,
                          //     prefixIcon: Icon(
                          //       Icons.calendar_today_outlined,
                          //       color:
                          //           Get.isDarkMode
                          //               ? Colors.grey[400]
                          //               : Colors.grey[600],
                          //     ),
                          //     border: OutlineInputBorder(
                          //       borderRadius: BorderRadius.circular(12),
                          //       borderSide: BorderSide.none,
                          //     ),
                          //     filled: true,
                          //     fillColor:
                          //         Get.isDarkMode
                          //             ? const Color(0xFF1E1E1E)
                          //             : Colors.grey[100],
                          //     labelStyle: TextStyle(
                          //       color:
                          //           Get.isDarkMode
                          //               ? Colors.grey[400]
                          //               : Colors.grey[600],
                          //     ),
                          //     hintStyle: TextStyle(
                          //       color:
                          //           Get.isDarkMode
                          //               ? Colors.grey[400]
                          //               : Colors.grey[600],
                          //     ),
                          //   ),
                          //   items: List.generate(
                          //     50,
                          //     (index) => DropdownMenuItem<int>(
                          //       value: DateTime.now().year - 50 + index,
                          //       child: Text(
                          //         '${DateTime.now().year - 50 + index}',
                          //       ),
                          //     ),
                          //   ),
                          //   onChanged: (int? newValue) {
                          //     setState(() {
                          //       _selectedBirthYear = newValue;
                          //     });
                          //   },
                          //   validator: (value) {
                          //     if (value == null) {
                          //       return AppStrings.pleaseSelectBirthYear;
                          //     }
                          //     return null;
                          //   },
                          // ),
                          // const SizedBox(height: 16),

                          // Gender Dropdown
                          // DropdownButtonFormField<String>(
                          //   value: _selectedGender,
                          //   style: TextStyle(
                          //     color: Get.isDarkMode ? Colors.white : Colors.black,
                          //   ),
                          //   decoration: InputDecoration(
                          //     labelText: AppStrings.gender,
                          //     hintText: AppStrings.selectGender,
                          //     prefixIcon: Icon(
                          //       Icons.person_outline,
                          //       color:
                          //           Get.isDarkMode
                          //               ? Colors.grey[400]
                          //               : Colors.grey[600],
                          //     ),
                          //     border: OutlineInputBorder(
                          //       borderRadius: BorderRadius.circular(12),
                          //       borderSide: BorderSide.none,
                          //     ),
                          //     filled: true,
                          //     fillColor:
                          //         Get.isDarkMode
                          //             ? const Color(0xFF1E1E1E)
                          //             : Colors.grey[100],
                          //     labelStyle: TextStyle(
                          //       color:
                          //           Get.isDarkMode
                          //               ? Colors.grey[400]
                          //               : Colors.grey[600],
                          //     ),
                          //     hintStyle: TextStyle(
                          //       color:
                          //           Get.isDarkMode
                          //               ? Colors.grey[400]
                          //               : Colors.grey[600],
                          //     ),
                          //   ),
                          //   items:
                          //       _genders.map((String gender) {
                          //         return DropdownMenuItem<String>(
                          //           value: gender,
                          //           child: Text(gender),
                          //         );
                          //       }).toList(),
                          //   onChanged: (String? newValue) {
                          //     setState(() {
                          //       _selectedGender = newValue;
                          //     });
                          //   },
                          //   validator: (value) {
                          //     if (value == null || value.isEmpty) {
                          //       return AppStrings.pleaseSelectGender;
                          //     }
                          //     return null;
                          //   },
                          // ),
                          // const SizedBox(height: 16),

                          // Native Language Dropdown
                          DropdownButtonFormField<String>(
                            value: _selectedNativeLanguage,
                            style: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.white
                                      : AppColors.textColor,
                              fontSize: 15,
                            ),
                            decoration: InputDecoration(
                              hintText: 'select_native_language'.tr,
                              prefixIcon: Icon(
                                Icons.language_outlined,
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
                            ),
                            items:
                                _languages.map((String language) {
                                  return DropdownMenuItem<String>(
                                    value: language,
                                    child: Text(language),
                                  );
                                }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedNativeLanguage = newValue;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please_select_native_language'.tr;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),

                          // Submit Button
                          ElevatedButton(
                            onPressed: _isLoading ? null : _submitProfile,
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
                                      'submit'.tr,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
