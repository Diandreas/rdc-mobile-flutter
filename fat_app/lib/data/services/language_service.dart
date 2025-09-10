import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static const String _languageKey = 'language_code';
  final SharedPreferences _prefs;

  LanguageService(this._prefs);

  Future<void> saveLanguage(Locale locale) async {
    await _prefs.setString(_languageKey, locale.languageCode);
  }

  Locale getLanguage() {
    final String? languageCode = _prefs.getString(_languageKey);
    if (languageCode == null) {
      return const Locale('fr'); // Default to French
    }
    return Locale(languageCode);
  }
}
