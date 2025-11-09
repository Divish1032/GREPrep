import 'package:flutter/material.dart';

import '../constants/colors.dart';

class AppTheme {
  static final _baseLight = ThemeData.light();

  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.bgLight,
    iconTheme: IconThemeData(color: AppColors.iconColor, size: 20),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      linearTrackColor: AppColors.progressBarTrackBackground,
      linearMinHeight: 8,
      borderRadius: BorderRadius.circular(12),
    ),
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: AppColors.textColor),
      backgroundColor: AppColors.bgLight,
    ),
    cardTheme: CardThemeData(
      color: AppColors.primaryWhite,
      surfaceTintColor: AppColors.primaryWhite,
    ),
    listTileTheme: ListTileThemeData(textColor: AppColors.textColor, iconColor: AppColors.iconColor),
    textTheme: _baseLight.textTheme.apply(bodyColor: AppColors.textColor, displayColor: AppColors.textColor),
    colorScheme: ColorScheme.light(primary: AppColors.primary, secondary: AppColors.accent),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.bgDark,
      foregroundColor: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.bgDark,
    cardTheme: CardThemeData(
      color: AppColors.bgDarkSecondary,
      surfaceTintColor: AppColors.bgDarkSecondary,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      linearTrackColor: AppColors.progressBarTrackBackgroundDark,
      linearMinHeight: 8,
      borderRadius: BorderRadius.circular(12),
    ),
    drawerTheme: DrawerThemeData(backgroundColor: AppColors.bgDark),
    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.bgDarkSecondary,
    ),
  );
}
