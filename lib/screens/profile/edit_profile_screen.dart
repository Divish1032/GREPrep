import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/colors.dart';
import '../../constants/profile_constants.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  String? _selectedCountry;
  String? _selectedNativeLanguage;
  bool _isLoading = false;

  // Get translated language list
  List<String> get _languages => ProfileConstants.languageKeys.map((key) => key.tr).toList();

  // Get translated country list
  List<String> get _countries => ProfileConstants.countryKeys.map((key) => key.tr).toList();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    setState(() => _isLoading = true);
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        Get.offAllNamed('/login');
        return;
      }

      final userData =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get();

      if (userData.exists) {
        final username = userData.data()?['username'] ?? '';

        // Convert stored translation keys to current language values
        final savedCountryKey = userData.data()?['country'] as String?;
        final savedLanguageKey = userData.data()?['nativeLanguage'] as String?;

        String? countryValue;
        if (savedCountryKey != null && ProfileConstants.countryKeys.contains(savedCountryKey)) {
          countryValue = savedCountryKey.tr;
        }

        String? languageValue;
        if (savedLanguageKey != null && ProfileConstants.languageKeys.contains(savedLanguageKey)) {
          languageValue = savedLanguageKey.tr;
        }

        setState(() {
          _usernameController.text = username;
          _selectedCountry = countryValue;
          _selectedNativeLanguage = languageValue;
        });
      }
    } catch (e) {
      final errorMessage = 'error_loading_profile'.tr;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$errorMessage: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        Get.offAllNamed('/login');
        return;
      }

      // Convert translated values back to translation keys for Firestore
      String? countryKey;
      if (_selectedCountry != null) {
        final countryIndex = _countries.indexOf(_selectedCountry!);
        if (countryIndex != -1) {
          countryKey = ProfileConstants.countryKeys[countryIndex];
        }
      }

      String? languageKey;
      if (_selectedNativeLanguage != null) {
        final languageIndex = _languages.indexOf(_selectedNativeLanguage!);
        if (languageIndex != -1) {
          languageKey = ProfileConstants.languageKeys[languageIndex];
        }
      }

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .update({
            'username': _usernameController.text.trim(),
            'country': countryKey,
            'nativeLanguage': languageKey,
          });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('profile_updated_successfully'.tr)),
      );
      Get.back();
    } catch (e) {
      final errorMessage = 'error_updating_profile'.tr;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$errorMessage: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.isDarkMode ? AppColors.bgDark : AppColors.bgLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'edit_profile'.tr,
          style: TextStyle(
            color: Get.isDarkMode ? Colors.white : AppColors.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Username Field
                        TextFormField(
                          controller: _usernameController,
                          style: TextStyle(
                            color: Get.isDarkMode ? Colors.white : Colors.black,
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            labelText: 'username'.tr,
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
                                    : Colors.grey.shade50,
                            labelStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : AppColors.textColor,
                              fontSize: 15,
                            ),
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
                            color: Get.isDarkMode ? Colors.white : Colors.black,
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            labelText: 'country'.tr,
                            hintText: 'select_country'.tr,
                            prefixIcon: Icon(
                              Icons.location_on_outlined,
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
                                    : Colors.grey.shade50,
                            labelStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : AppColors.textColor,
                              fontSize: 15,
                            ),
                            hintStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : AppColors.textColor,
                              fontSize: 15,
                            ),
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

                        // Native Language Dropdown
                        DropdownButtonFormField<String>(
                          value: _selectedNativeLanguage,
                          style: TextStyle(
                            color: Get.isDarkMode ? Colors.white : Colors.black,
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            labelText: 'native_language'.tr,
                            hintText: 'select_native_language'.tr,
                            prefixIcon: Icon(
                              Icons.language_outlined,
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
                                    : Colors.grey.shade50,
                            labelStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : AppColors.textColor,
                              fontSize: 15,
                            ),
                            hintStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : AppColors.textColor,
                              fontSize: 15,
                            ),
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

                        // Update Button
                        ElevatedButton(
                          onPressed: _isLoading ? null : _updateProfile,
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
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                    ),
                                  )
                                  : Text(
                                    'update_profile'.tr,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
    );
  }
}
