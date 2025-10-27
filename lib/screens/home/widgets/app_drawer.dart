import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/blocs/auth/auth_bloc.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/routes/app_routes.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../blocs/app/app_bloc.dart';
import '../../../localization/locale_service.dart';
import '../../../theme/theme_service.dart';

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

  void _openTermsAndConditions() async {
    String url = context.read<AppBloc>().state.appConstants['tncUrl'] ?? '';
    if (!await launchUrl(Uri.parse(url))) {
      log('Could not launch $url');
    }
  }

  void _openPrivacyPolicy() async {
    String url = context.read<AppBloc>().state.appConstants['privacyPolicyUrl'] ?? '';
    if (!await launchUrl(Uri.parse(url))) {
      log('Could not launch $url');
    }
  }

  void _openContactUs() async {
    String url = context.read<AppBloc>().state.appConstants['contactUsForm'] ?? '';
    if (!await launchUrl(Uri.parse(url))) {
      log('Could not launch $url');
    }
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
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm'),
          content: const Text('Are you sure you want to delete your account?'),
          actions: <Widget>[
            TextButton(child: const Text('Cancel'), onPressed: () => Navigator.of(context).pop()),
            TextButton(
              child: const Text('Yes'),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                context.read<AuthBloc>().add(AuthDeleteAccountRequested());
              },
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        Get.snackbar(
          'Error',
          'No user found. Please try logging in again.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Show loading indicator
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      // Delete user data from Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .delete();
      // Delete user_word_activity data from Firestore
      await FirebaseFirestore.instance
          .collection('user_word_activity')
          .doc(user.uid)
          .delete();

      // Delete user authentication
      await user.delete();

      // Close loading indicator
      Get.back();

      // Show success message and navigate to login
      Get.snackbar(
        'Success',
        'Your account has been deleted successfully.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Navigate to login screen
      Get.offAllNamed(Routes.login);
    } on FirebaseAuthException catch (e) {
      // Close loading indicator
      Get.back();

      String errorMessage;
      switch (e.code) {
        case 'requires-recent-login':
          errorMessage = 'Please log in again before deleting your account.';
          break;
        case 'user-not-found':
          errorMessage = 'No user found. Please try logging in again.';
          break;
        default:
          errorMessage =
              e.message ?? 'An error occurred while deleting your account.';
      }

      Get.snackbar(
        'Error',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      // Close loading indicator
      Get.back();

      Get.snackbar(
        'Error',
        'An unexpected error occurred. Please try again later.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void _shareApp() {
    final shareText = "Check out this awesome GRE flashcard app: https://www.google.com";
    SharePlus.instance.share(ShareParams(text: shareText));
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
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(left: 20, bottom: 20, right: 12, top: size.height * 0.12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Get.isDarkMode ? AppColors.bgDarkSecondary : Theme.of(context).primaryColor,
              ),
              child: StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance.collection('users').doc(user?.uid).snapshots(),
                builder: (context, snapshot) {
                  final userData = snapshot.data?.data() as Map<String, dynamic>?;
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
                            style: context.textTheme.headlineSmall?.copyWith(color: AppColors.primaryWhite),
                          ),
                          const SizedBox(height: 4),
                          Text(email, style: context.textTheme.bodyMedium?.copyWith(color: AppColors.primaryWhite)),
                        ],
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                          icon: Icon(FontAwesomeIcons.userPen, color: AppColors.primaryWhite),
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
              leading: Icon(Get.isDarkMode ? FontAwesomeIcons.moon : FontAwesomeIcons.sun),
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
            // ListTile(
            //   leading: Icon(FontAwesomeIcons.language),
            //   title: const Text('Language'),
            //   trailing: Container(
            //     decoration: BoxDecoration(
            //       color: Get.isDarkMode ? AppColors.bgDarkSecondary : AppColors.primaryLightGrey,
            //       borderRadius: BorderRadius.circular(20),
            //     ),
            //     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            //     child: DropdownButton<Locale>(
            //       value: _selectedLocale,
            //       underline: const SizedBox(),
            //       onChanged: _onLocaleChanged,
            //       padding: EdgeInsets.zero,
            //       isDense: true,
            //       items: List.generate(
            //         AppTranslations.locales.length,
            //         (i) => DropdownMenuItem(
            //           value: AppTranslations.locales[i],
            //           child: Row(
            //             children: [
            //               CountryFlag.fromLanguageCode(
            //                 AppTranslations.locales[i].languageCode,
            //                 width: 18,
            //                 height: 18,
            //                 shape: const Circle(),
            //               ),
            //               const SizedBox(width: 6),
            //               Text(AppTranslations.languageNames[i], style: context.textTheme.bodyMedium),
            //             ],
            //           ),
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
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
              leading: const Icon(FontAwesomeIcons.share),
              title: const Text('Share App'),
              onTap: () {
                Get.back();
                _shareApp();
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
              leading: Icon(FontAwesomeIcons.trashCan, color: AppColors.primaryError),
              title: Text('Delete Account', style: TextStyle(color: AppColors.primaryError)),
              onTap: () {
                Get.back();
                _deleteAccount();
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
