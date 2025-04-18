import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService {
  static final _box = GetStorage();
  static const _key = 'isDarkMode';

  static ThemeMode get theme {
    if (!_box.hasData(_key)) {
      return ThemeMode.system;
    }
    return _box.read(_key) ? ThemeMode.dark : ThemeMode.light;
  }

  static void switchTheme() {
    final newIsDark = !(theme == ThemeMode.dark);
    Get.changeThemeMode(newIsDark ? ThemeMode.dark : ThemeMode.light);
    _box.write(_key, newIsDark);
  }
}
