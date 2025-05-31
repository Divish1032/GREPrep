import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../routes/app_routes.dart';
import '../../constants/string.dart';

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
        Get.offAllNamed(Routes.login);
        return;
      }

      // Check if username is already taken
      final usernameQuery =
          await FirebaseFirestore.instance
              .collection('users')
              .where('username', isEqualTo: _usernameController.text.trim())
              .get();

      if (usernameQuery.docs.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Username is already taken')),
        );
        setState(() => _isLoading = false);
        return;
      }

      await FirebaseFirestore.instance.collection('users').doc(user.uid).update(
        {
          'username': _usernameController.text.trim(),
          'email': user.email,
          'country': _selectedCountry,
          // 'dobYear': _selectedBirthYear,
          // 'gender': _selectedGender,
          'nativeLanguage': _selectedNativeLanguage,
          'profile': true,
        },
      );

      Get.offAllNamed(Routes.home);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error updating profile: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _logout() {
    context.read<AuthBloc>().add(AuthSignOutRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          Get.offAllNamed(Routes.login);
        }
      },
      child: Scaffold(
        backgroundColor:
            Get.isDarkMode ? const Color(0xFF121212) : Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Get.isDarkMode ? Colors.white : const Color(0xFF1A237E),
            ),
            onPressed: () => Get.back(),
          ),
          actions: [
            TextButton(
              onPressed: _logout,
              child: Text(
                AppStrings.logout,
                style: TextStyle(
                  color:
                      Get.isDarkMode ? Colors.white : const Color(0xFF1A237E),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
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
                    AppStrings.completeProfile,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color:
                          Get.isDarkMode
                              ? Colors.white
                              : const Color(0xFF1A237E),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),

                  // Profile Form
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Username Field
                        TextFormField(
                          controller: _usernameController,
                          style: TextStyle(
                            color: Get.isDarkMode ? Colors.white : Colors.black,
                          ),
                          decoration: InputDecoration(
                            labelText: AppStrings.username,
                            hintText: AppStrings.enterUsername,
                            prefixIcon: Icon(
                              Icons.person_outline,
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor:
                                Get.isDarkMode
                                    ? const Color(0xFF1E1E1E)
                                    : Colors.grey[100],
                            labelStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                            ),
                            hintStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.pleaseEnterUsername;
                            }
                            if (value.length < 3) {
                              return AppStrings.usernameMinLength;
                            }
                            if (value.contains(' ')) {
                              return AppStrings.usernameNoSpaces;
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
                          ),
                          decoration: InputDecoration(
                            labelText: AppStrings.country,
                            hintText: AppStrings.selectCountry,
                            prefixIcon: Icon(
                              Icons.location_on_outlined,
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor:
                                Get.isDarkMode
                                    ? const Color(0xFF1E1E1E)
                                    : Colors.grey[100],
                            labelStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                            ),
                            hintStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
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
                              return AppStrings.pleaseSelectCountry;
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
                            color: Get.isDarkMode ? Colors.white : Colors.black,
                          ),
                          decoration: InputDecoration(
                            labelText: AppStrings.nativeLanguage,
                            hintText: AppStrings.selectNativeLanguage,
                            prefixIcon: Icon(
                              Icons.language_outlined,
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor:
                                Get.isDarkMode
                                    ? const Color(0xFF1E1E1E)
                                    : Colors.grey[100],
                            labelStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                            ),
                            hintStyle: TextStyle(
                              color:
                                  Get.isDarkMode
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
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
                              return AppStrings.pleaseSelectNativeLanguage;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),

                        // Submit Button
                        ElevatedButton(
                          onPressed: _isLoading ? null : _submitProfile,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1A237E),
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
                                  : const Text(
                                    AppStrings.submit,
                                    style: TextStyle(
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
    );
  }
}
