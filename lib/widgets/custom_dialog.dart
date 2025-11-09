import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/colors.dart';

/// A beautiful, reusable custom dialog with smooth animations
///
/// Supports:
/// - Custom icon with color
/// - Title and message
/// - Two action buttons (cancel + confirm)
/// - Dark/Light mode theming
/// - Scale + Fade animation
class CustomDialog {
  /// Shows an animated confirmation dialog
  ///
  /// Parameters:
  /// - [context]: BuildContext for showing dialog
  /// - [icon]: Icon to display at the top
  /// - [iconColor]: Color for the icon
  /// - [iconBackgroundColor]: Background color for icon circle (optional)
  /// - [title]: Dialog title text
  /// - [message]: Dialog message/content text
  /// - [cancelText]: Text for cancel button (defaults to 'cancel'.tr)
  /// - [confirmText]: Text for confirm button
  /// - [confirmColor]: Color for confirm button (optional, uses theme color by default)
  /// - [onConfirm]: Callback when confirm is pressed
  /// - [isDangerous]: If true, shows confirm button in red (for destructive actions)
  static Future<void> show({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    Color? iconBackgroundColor,
    required String title,
    required String message,
    String? cancelText,
    required String confirmText,
    Color? confirmColor,
    required VoidCallback onConfirm,
    bool isDangerous = false,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: Material(
            type: MaterialType.transparency,
            child: ScaleTransition(
              scale: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutBack,
              ),
              child: FadeTransition(
                opacity: animation,
                child: _CustomDialogContent(
                  icon: icon,
                  iconColor: iconColor,
                  iconBackgroundColor: iconBackgroundColor,
                  title: title,
                  message: message,
                  cancelText: cancelText ?? 'cancel'.tr,
                  confirmText: confirmText,
                  confirmColor: confirmColor,
                  onConfirm: onConfirm,
                  isDangerous: isDangerous,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CustomDialogContent extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color? iconBackgroundColor;
  final String title;
  final String message;
  final String cancelText;
  final String confirmText;
  final Color? confirmColor;
  final VoidCallback onConfirm;
  final bool isDangerous;

  const _CustomDialogContent({
    required this.icon,
    required this.iconColor,
    this.iconBackgroundColor,
    required this.title,
    required this.message,
    required this.cancelText,
    required this.confirmText,
    this.confirmColor,
    required this.onConfirm,
    required this.isDangerous,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Get.isDarkMode;
    final defaultIconBgColor = iconBackgroundColor ?? iconColor.withOpacity(0.15);
    final defaultConfirmColor = confirmColor ?? (isDangerous ? Colors.red : AppColors.primary);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.bgDarkSecondary : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: defaultIconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 32,
            ),
          ),
          const SizedBox(height: 20),

          // Title
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Message
          Text(
            message,
            style: TextStyle(
              fontSize: 15,
              color: isDarkMode ? Colors.grey.shade300 : Colors.grey.shade700,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),

          // Action Buttons
          Row(
            children: [
              // Cancel Button
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                      color: isDarkMode ? Colors.grey.shade700 : Colors.grey.shade300,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    cancelText,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.grey.shade300 : Colors.grey.shade700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Confirm Button
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    onConfirm();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: defaultConfirmColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    confirmText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
