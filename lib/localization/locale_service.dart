import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app_translations.dart';

/// Service for managing app localization
///
/// This service handles:
/// - Detecting system language on first launch
/// - Persisting user's manual language selection
/// - Providing fallback to English when needed
///
/// Note: Keyboard language is controlled by the operating system, not the app.
/// Flutter does not provide APIs to programmatically change system keyboard language.
/// Users can switch keyboard languages through their device's keyboard settings.
class LocaleService {
  static final _box = GetStorage();
  static const _key = 'locale';

  /// Get the current locale
  /// Priority: 1. Stored locale (user selected), 2. Device locale, 3. English default
  static Locale get locale {
    // Check if user has manually selected a locale
    final stored = _box.read<String?>(_key);
    if (stored != null && stored.contains('_')) {
      final parts = stored.split('_');
      final locale = Locale(parts[0], parts[1]);

      // Validate that stored locale is still supported
      if (_isSupportedLocale(locale)) {
        return locale;
      }
    }

    // If no stored locale, try to match device locale
    final device = Get.deviceLocale;
    if (device != null) {
      // First try exact match (language + country)
      for (final supported in AppTranslations.locales) {
        if (supported.languageCode == device.languageCode &&
            supported.countryCode == device.countryCode) {
          return supported;
        }
      }

      // If no exact match, try matching just the language code
      for (final supported in AppTranslations.locales) {
        if (supported.languageCode == device.languageCode) {
          return supported;
        }
      }
    }

    // Default to English (US)
    return const Locale('en', 'US');
  }

  /// Change the app locale and persist the selection
  static void changeLocale(Locale locale) {
    if (_isSupportedLocale(locale)) {
      Get.updateLocale(locale);
      _box.write(_key, '${locale.languageCode}_${locale.countryCode}');
    }
  }

  /// Check if a locale is supported by the app
  static bool _isSupportedLocale(Locale locale) {
    return AppTranslations.locales.any(
      (supported) =>
          supported.languageCode == locale.languageCode &&
          supported.countryCode == locale.countryCode,
    );
  }

  /// Get the currently active locale
  static Locale get currentLocale => Get.locale ?? locale;

  /// Clear stored locale preference (revert to system default)
  static void clearLocalePreference() {
    _box.remove(_key);
    final defaultLocale = locale;
    Get.updateLocale(defaultLocale);
  }
}
