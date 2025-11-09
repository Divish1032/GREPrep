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
import '../../../localization/app_translations.dart';
import '../../../localization/locale_service.dart';
import '../../../theme/theme_service.dart';
import '../../../widgets/custom_dialog.dart';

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
    // Capture the AuthBloc reference before showing the dialog
    final authBloc = context.read<AuthBloc>();

    CustomDialog.show(
      context: context,
      icon: Icons.logout_rounded,
      iconColor: Colors.orange,
      title: 'logout_confirm_title'.tr,
      message: 'logout_confirm_message'.tr,
      confirmText: 'logout'.tr,
      isDangerous: false,
      onConfirm: () {
        authBloc.add(AuthSignOutRequested());
        // Navigate to login after logout
        Get.offAllNamed(Routes.login);
      },
    );
  }

  void _deleteAccount() {
    // Capture the AuthBloc reference before showing the dialog
    final authBloc = context.read<AuthBloc>();

    CustomDialog.show(
      context: context,
      icon: Icons.warning_rounded,
      iconColor: Colors.red,
      title: 'delete_account_confirm_title'.tr,
      message: 'delete_account_confirm_message'.tr,
      confirmText: 'yes'.tr,
      isDangerous: true,
      onConfirm: () {
        authBloc.add(AuthDeleteAccountRequested());
        // Note: Delete account handler already includes navigation in AuthBloc
      },
    );
  }

  void _shareApp() {
    final shareText = "share_app_text".tr;
    SharePlus.instance.share(ShareParams(text: shareText));
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    Size size = MediaQuery.of(context).size;

    return BlocListener<AuthBloc, AuthState>(
      listener: (_, state) {
        if (state is Unauthenticated) {
          Get.offAllNamed(Routes.login);
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Drawer(
        width: size.width * 0.8,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                left: size.width * 0.04,
                bottom: 20,
                right: size.width * 0.04,
                top: size.height * 0.12,
              ),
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
                          tooltip: 'edit_profile'.tr,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            ListTile(
              leading: Icon(Get.isDarkMode ? FontAwesomeIcons.moon : FontAwesomeIcons.sun),
              contentPadding: EdgeInsets.only(left: size.width * 0.04, right: size.width * 0.02),
              title: Text('enable_dark_mode'.tr),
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
              leading: const Icon(FontAwesomeIcons.language),
              title: Text('settings_language'.tr),
              contentPadding: EdgeInsets.only(left: size.width * 0.04, right: size.width * 0.02),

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
                      child: Text(AppTranslations.languageNames[i], style: context.textTheme.bodyMedium),
                    ),
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.file),
              title: Text('terms_and_conditions'.tr),
              onTap: () {
                _openTermsAndConditions();
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.userShield),
              title: Text('privacy_policy'.tr),
              onTap: () {
                _openPrivacyPolicy();
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.addressCard),
              title: Text('contact_us'.tr),
              onTap: () {
                Get.back();
                _openContactUs();
              },
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.share),
              title: Text('share_app'.tr),
              onTap: () {
                Get.back();
                _shareApp();
              },
            ),
            ListTile(
              leading: const Icon(FontAwesomeIcons.rightFromBracket),
              title: Text('logout'.tr),
              onTap: () {
                Get.back(); // Close drawer first
                _logout(context);
              },
            ),
            ListTile(
              leading: Icon(FontAwesomeIcons.trashCan, color: AppColors.primaryError),
              title: Text('delete_account'.tr, style: TextStyle(color: AppColors.primaryError)),
              onTap: () {
                Get.back();
                _deleteAccount();
              },
            ),
            SizedBox(height: size.height * 0.21),
            Padding(padding: const EdgeInsets.all(20.0), child: Text('version'.tr, style: context.textTheme.bodyLarge)),
            // SizedBox(height: size.height * 0.),
          ],
        ),
      ),
    );
  }
}
