import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/auth/auth_bloc.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/routes/app_routes.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../localization/app_translations.dart';
import '../../../localization/locale_service.dart';
import '../../../theme/theme_service.dart';

typedef VoidCallback = void Function();
typedef BoolCallback = void Function(bool);

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  late Locale _selectedLocale;

  @override
  void initState() {
    super.initState();
    _selectedLocale = LocaleService.locale;
  }

  void _onLocaleChanged(Locale? locale) {
    if (locale != null) {
      LocaleService.changeLocale(locale);
      setState(() {
        _selectedLocale = locale;
      });
    }
  }

  void _toggleTheme() {
    ThemeService.switchTheme();
  }

  void _editProfile() {
    Get.back();
    Get.toNamed(Routes.editProfile);
  }

  void _openTermsAndConditions() {
    Get.snackbar('Action', 'Open Terms and Conditions!');
  }

  void _openPrivacyPolicy() {
    Get.snackbar('Action', 'Open Privacy Policy!');
  }

  void _openContactUs() {
    Get.snackbar('Action', 'Open Contact Us!');
  }

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: <Widget>[
            TextButton(child: const Text('Cancel'), onPressed: () => Navigator.of(context).pop()),
            TextButton(
              child: const Text('Logout'),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                context.read<AuthBloc>().add(AuthSignOutRequested());
                Get.offAllNamed(Routes.login); // Navigate to login screen
              },
            ),
          ],
        );
      },
    );
  }

  void _deleteAccount() {
    Get.snackbar(
      'Action',
      'Attempting to delete account (show confirmation first)!',
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    Size size = MediaQuery.of(context).size;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          Get.offAllNamed(Routes.login);
        } else if (state is AuthFailure) {
          Get.snackbar(
            'Error',
            state.message,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      },
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                left: 20,
                bottom: 20,
                right: 12,
                top: size.height * 0.12,
              ),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color:
                    Get.isDarkMode
                        ? AppColors.bgDarkSecondary
                        : Theme.of(context).primaryColor,
              ),
              child: StreamBuilder<DocumentSnapshot>(
                stream:
                    FirebaseFirestore.instance
                        .collection('users')
                        .doc(user?.uid)
                        .snapshots(),
                builder: (context, snapshot) {
                  final userData =
                      snapshot.data?.data() as Map<String, dynamic>?;
                  final username = userData?['username'] ?? 'User';
                  final email = user?.email ?? '';

                  return Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Text(
                            username,
                            style: context.textTheme.headlineMedium?.copyWith(
                              color: AppColors.primaryWhite,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            email,
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: AppColors.primaryWhite,
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        top: 8,
                        right: 0,
                        child: IconButton(
                          icon: Icon(
                            FontAwesomeIcons.userPen,
                            color: AppColors.primaryWhite,
                          ),
                          onPressed: _editProfile,
                          tooltip: 'Edit Profile',
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            ListTile(
              leading: Icon(
                Get.isDarkMode ? FontAwesomeIcons.moon : FontAwesomeIcons.sun,
              ),
              title: const Text('Enable dark mode'),
              trailing: Transform.scale(
                scale: 0.8,
                child: Switch.adaptive(
                  value: Get.isDarkMode,
                  activeColor: AppColors.primary,
                  onChanged: (bool value) {
                    _toggleTheme();
                  },
                ),
              ),
            ),
            ListTile(
              leading: Icon(FontAwesomeIcons.language),
              title: const Text('Language'),
              trailing: Container(
                decoration: BoxDecoration(
                  color: Get.isDarkMode ? AppColors.bgDarkSecondary : AppColors.primaryLightGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: DropdownButton<Locale>(
                  value: _selectedLocale,
                  underline: const SizedBox(),
                  onChanged: _onLocaleChanged,
                  padding: EdgeInsets.zero,
                  isDense: true,
                  items: List.generate(
                    AppTranslations.locales.length,
                    (i) => DropdownMenuItem(
                      value: AppTranslations.locales[i],
                      child: Row(
                        children: [
                          CountryFlag.fromLanguageCode(
                            AppTranslations.locales[i].languageCode,
                            width: 18,
                            height: 18,
                            shape: const Circle(),
                          ),
                          const SizedBox(width: 6),
                          Text(AppTranslations.languageNames[i], style: context.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.file),
              title: const Text('Terms and Conditions'),
              onTap: () {
                _openTermsAndConditions();
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.userShield),
              title: const Text('Privacy Policy'),
              onTap: () {
                _openPrivacyPolicy();
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.addressCard),
              title: const Text('Contact Us'),
              onTap: () {
                Get.back();
                _openContactUs();
              },
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.rightFromBracket),
              title: const Text('Logout'),
              onTap: () {
                Get.back(); // Close drawer first
                _logout(context);
              },
            ),
            ListTile(
              leading: Icon(
                FontAwesomeIcons.trashCan,
                color: AppColors.primaryError,
              ),
              title: Text(
                'Delete Account',
                style: TextStyle(color: AppColors.primaryError),
              ),
              onTap: () {
                _deleteAccount();
                Get.back();
              },
            ),
            SizedBox(height: size.height * 0.21),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text('Version 1.0.0', style: context.textTheme.bodyLarge),
            ),
            // SizedBox(height: size.height * 0.),
          ],
        ),
      ),
    );
  }
}
