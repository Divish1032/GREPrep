import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gre_prep/widgets/custom_button.dart';

class ErrorScreen extends StatelessWidget {
  final String message;
  final Function onReload;

  const ErrorScreen({super.key, required this.message, required this.onReload});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(),
      extendBodyBehindAppBar: true,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface),
              ),
              const SizedBox(height: 24),
              CustomButton(
                onPressed: () => onReload(),
                text: 'reload'.tr,
                textColor: Colors.white,
                icon: Icon(Icons.refresh, color: Colors.white),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                borderRadius: 12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
