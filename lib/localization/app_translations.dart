import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AppTranslations extends Translations {
  static final locales = [
    const Locale('en', 'US'),
    const Locale('es', 'ES'),
    // add more here as you extend `keys`
  ];

  static final languageNames = [
    'English',
    'Español',
  ];

  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'splash_message': 'Build your GRE vocab!',
      'login':          'Login',
      'signup':         'Sign Up',
      'home':           'Home',
      'decks':          'Decks',
      'flashcards':     'Flashcards',
      'settings':       'Settings',
      'toggle_theme':   'Toggle Theme',
      'settings_language': 'Language',
    },
    'es_ES': {
      'splash_message': '¡Mejora tu vocabulario GRE!',
      'login':          'Iniciar sesión',
      'signup':         'Registrarse',
      'home':           'Inicio',
      'decks':          'Barajas',
      'flashcards':     'Tarjetas',
      'settings':       'Configuración',
      'toggle_theme':   'Cambiar tema',
      'settings_language': 'Idioma',
    },
    // add more locales here …
  };
}
