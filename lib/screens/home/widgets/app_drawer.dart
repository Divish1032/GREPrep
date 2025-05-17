import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/colors.dart';

import '../../../theme/theme_service.dart';

typedef VoidCallback = void Function();
typedef BoolCallback = void Function(bool);

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _toggleTheme() {
    ThemeService.switchTheme();
  }

  void _editProfile() {
    // Get.toNamed(Routes.settings);
    Get.snackbar('Profile Edit', 'Navigated to settings screen!'); // Example feedback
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

  void _logout() {
    Get.snackbar('Action', 'Logging out!');
  }

  void _deleteAccount() {
    Get.snackbar('Action', 'Attempting to delete account (show confirmation first)!');
  }

  @override
  Widget build(BuildContext context) {
    String userName = 'User Name'; // TODO: Fetch actual user name
    String userEmail = 'user.email@example.com';

    Size size = MediaQuery.of(context).size;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(left: 20, bottom: 20, right: 12, top: size.height * 0.12),
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Get.isDarkMode ? AppColors.bgDarkSecondary : Theme.of(context).primaryColor,
            ),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    Text(userName, style: context.textTheme.headlineMedium?.copyWith(color: AppColors.primaryWhite)),
                    const SizedBox(height: 4),
                    Text(userEmail, style: context.textTheme.bodyLarge?.copyWith(color: AppColors.primaryWhite)),
                  ],
                ),
                Positioned(
                  top: 8,
                  right: 0,
                  child: IconButton(
                    icon: Icon(
                      FontAwesomeIcons.userPen,
                      color: AppColors.primaryWhite,
                    ), // Icon color matching header text
                    onPressed: () {
                      _editProfile();
                      Get.back();
                    },
                    tooltip: 'Edit Profile',
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Get.isDarkMode ? FontAwesomeIcons.moon : FontAwesomeIcons.sun),
            title: Text('Enable dark mode'),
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
            leading: Icon(FontAwesomeIcons.file),
            title: Text('Terms and Conditions'),

            onTap: () {
              _openTermsAndConditions();
              Get.back();
            },
          ),
          ListTile(
            leading: Icon(FontAwesomeIcons.userShield),
            title: Text('Privacy Policy'),
            onTap: () {
              _openPrivacyPolicy();
              Get.back();
            },
          ),
          ListTile(
            leading: Icon(FontAwesomeIcons.addressCard),
            title: Text('Contact Us'),
            onTap: () {
              _openContactUs();
              Get.back();
            },
          ),
          ListTile(
            leading: Icon(FontAwesomeIcons.rightFromBracket),
            title: Text('Logout'),
            onTap: () {
              _logout();
              Get.back();
            },
          ),
          ListTile(
            leading: Icon(FontAwesomeIcons.trashCan, color: AppColors.primaryError),
            title: Text('Delete Account', style: TextStyle(color: AppColors.primaryError)),
            onTap: () {
              _deleteAccount();
              Get.back();
            },
          ),
          SizedBox(height: size.height * 0.24),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text('Version 1.0.0', style: context.textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
