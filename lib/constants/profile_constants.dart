/// Constants for profile-related data
///
/// This file contains translation key mappings for countries and languages.
/// The keys are stored in Firestore, while the translated values are displayed in the UI.
class ProfileConstants {
  // Country translation keys (stored in Firestore)
  static const List<String> countryKeys = [
    'country_united_states',
    'country_united_kingdom',
    'country_canada',
    'country_australia',
    'country_india',
    'country_china',
    'country_japan',
    'country_germany',
    'country_france',
    'country_spain',
    'country_italy',
    'country_brazil',
    'country_mexico',
    'country_russia',
    'country_south_korea',
    'country_thailand',
    'country_malaysia',
    'country_vietnam',
    'country_bangladesh',
    'country_philippines',
    'country_other',
  ];

  // Language translation keys (stored in Firestore)
  static const List<String> languageKeys = [
    'lang_english',
    'lang_spanish',
    'lang_french',
    'lang_german',
    'lang_chinese',
    'lang_japanese',
    'lang_korean',
    'lang_hindi',
    'lang_arabic',
    'lang_russian',
    'lang_portuguese',
    'lang_italian',
    'lang_dutch',
    'lang_turkish',
    'lang_thai',
    'lang_malay',
    'lang_vietnamese',
    'lang_bengali',
    'lang_filipino',
    'lang_other',
  ];
}
