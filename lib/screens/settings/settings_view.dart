import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../localization/app_translations.dart';
import '../../localization/locale_service.dart';
import '../../theme/theme_service.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocale = LocaleService.locale;

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: ThemeService.switchTheme, child: Text('toggle_theme'.tr)),
            const SizedBox(height: 24),
            // Language picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('settings_language'.tr, style: TextStyle(fontSize: 16)),
                DropdownButton<Locale>(
                  value: currentLocale,
                  items: List.generate(
                    AppTranslations.locales.length,
                    (i) => DropdownMenuItem(
                      value: AppTranslations.locales[i],
                      child: Text(AppTranslations.languageNames[i]),
                    ),
                  ),
                  onChanged: (locale) {
                    if (locale != null) LocaleService.changeLocale(locale);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
