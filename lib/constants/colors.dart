import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF457CE8);
  static const accent = Color(0xFF646464);
  static const bgLight = AppColors.primaryWhite;
  static const bgDark = Color(0xFF1E1E1E);
  static const borderColor = Color(0xFFCCCCCC);
  static const textColor = Color(0xFF626262);
  static const iconColor = Color(0xFF626262);
  static const bgDarkSecondary = Color(0xff2f2f2f);
  static const bgDarkTertiary = Color(0xff3a3a3a);
  static const progressBarTrackBackground = Color(0xffEEEEEE);
  static const progressBarTrackBackgroundDark = Color(0xff424242);
  static const primaryLightGrey = Color(0xffEEEEEE);
  static const primaryWhite = Color(0xFFFFFFFF);
  static const primaryError = Color(0xFFFF5050);
  static const primaryTransparent = Color(0x00ffffff);
  static const primaryBoxShadow = Color(0xFFEEEEEE);
  static const resumeCardBackgroundColor = Color(0xFFEFB805);

  // Deck card colors - light mode
  static const deckNewLight = Color(0xFFE3F2FD); // Soft sky blue
  static const deckCompletedLight = Color(0xFFD4F1DD); // Soft mint green
  static const deckInProgressLight = Color(0xFFFAE9B9);

  // Deck card colors - dark mode (slightly muted versions)
  static const deckNewDark = Color(0xFF1E3A5F); // Deep blue
  static const deckCompletedDark = Color(0xFF3D5E42); // Muted forest green
  static const deckInProgressDark = Color(0xff6e5e3f);

  // Deck card footer colors - light mode
  static const deckFooterNew = Color(0xFF2196F3); // Vibrant blue
  static const deckFooterCompleted = Color(0xFF4CAF50); // Material green
  static const deckFooterInProgress = Color(0xFFEFB805);

  // Deck card footer colors - dark mode
  static const deckFooterNewDark = Color(0xFF64B5F6); // Bright blue for dark mode
  static const deckFooterCompletedDark = Color(0xFF66BB6A); // Brighter green for dark mode
  static const deckFooterInProgressDark = Color(0xFFffc61a);

  final List<Color> deckBackgroundColors = [
    Color(0xFFBBDEFB), // Light Blue
    Color(0xFFC8E6C9), // Light Green
    Color(0xFFFFF9C4), // Light Yellow
    Color(0xFFFFCCBC), // Light Peach
    Color(0xFFD1C4E9), // Light Lavender
  ];
}
