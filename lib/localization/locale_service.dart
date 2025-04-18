import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app_translations.dart';

class LocaleService {
  static final _box = GetStorage();
  static const _key = 'locale';

  static Locale get locale {
    final stored = _box.read<String?>(_key);
    if (stored != null && stored.contains('_')) {
      final parts = stored.split('_');
      return Locale(parts[0], parts[1]);
    }

    final device = Get.deviceLocale;
    if (device != null) {
      for (final supported in AppTranslations.locales) {
        if (supported.languageCode == device.languageCode &&
            supported.countryCode  == device.countryCode) {
          return supported;
        }
      }
    }

    return const Locale('en', 'US');
  }

  static void changeLocale(Locale locale) {
    Get.updateLocale(locale);
    _box.write(_key, '${locale.languageCode}_${locale.countryCode}');
  }
}
