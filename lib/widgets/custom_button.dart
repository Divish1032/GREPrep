import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/colors.dart';

class CustomButton extends StatelessWidget {
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final double? marginBottom;
  final bool showShadow;
  final double? borderRadius;
  final Color? borderColor;
  final double? borderWidth;
  final Color? backgroundColor;
  final VoidCallback? onPressed;
  final String? text;
  final Widget? icon;
  final double? textIconSpacing;
  final Color? textColor;
  final bool isLoading;
  final Color? loaderColor;
  final double? loaderWidth;

  const CustomButton({
    super.key,
    this.width,
    this.height,
    this.padding, // Default padding is now zero
    this.marginBottom,
    this.showShadow = false,
    this.borderRadius = 8.0,
    this.borderColor,
    this.borderWidth = 1.0,
    this.backgroundColor,
    required this.onPressed,
    required this.text,
    this.icon,
    this.textIconSpacing = 8.0,
    this.textColor,
    this.isLoading = false,
    this.loaderColor,
    this.loaderWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: marginBottom != null ? EdgeInsets.only(bottom: marginBottom!) : null,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
        border: borderColor != null ? Border.all(color: borderColor!, width: borderWidth ?? 1.0) : null,
        color: backgroundColor ?? Theme.of(context).primaryColor,
        boxShadow:
            showShadow
                ? [
                  BoxShadow(
                    color: AppColors.primaryBoxShadow,
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ]
                : null,
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          padding: padding ?? EdgeInsets.all(8), // Use the provided padding (default is zero)
          backgroundColor: AppColors.primaryTransparent,
          shadowColor: AppColors.primaryTransparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius ?? 8.0)),
          minimumSize: Size.zero, // Ensure minimum size doesn't add padding
          tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Remove extra padding around the tap target
        ),
        child:
            isLoading
                ? SizedBox(
                  width: loaderWidth ?? 24,
                  height: loaderWidth ?? 24,
                  child: CircularProgressIndicator(color: loaderColor ?? textColor, strokeWidth: 2),
                )
                : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (text != null) Text(text!, style: context.textTheme.titleSmall?.copyWith(color: textColor)),
                    if (icon != null) ...[SizedBox(width: text != null ? textIconSpacing : 0), icon!],
                  ],
                ),
      ),
    );
  }
}
