import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _themeKey = 'theme_mode';
  final SharedPreferences _prefs;

  ThemeService(this._prefs);

  /// Sauvegarde le mode de thème
  Future<void> saveThemeMode(ThemeMode themeMode) async {
    await _prefs.setString(_themeKey, themeMode.name);
  }

  /// Récupère le mode de thème sauvegardé
  ThemeMode getThemeMode() {
    final String? themeName = _prefs.getString(_themeKey);
    
    if (themeName == null) {
      return ThemeMode.system; // Par défaut
    }
    
    switch (themeName) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Vérifie si le mode sombre est activé
  bool get isDarkMode {
    final themeMode = getThemeMode();
    if (themeMode == ThemeMode.system) {
      // Pour le mode système, on retourne false par défaut
      // car on ne peut pas accéder au MediaQuery ici
      return false;
    }
    return themeMode == ThemeMode.dark;
  }

  /// Toggle entre light et dark mode
  Future<ThemeMode> toggleTheme() async {
    final currentMode = getThemeMode();
    ThemeMode newMode;
    
    switch (currentMode) {
      case ThemeMode.light:
        newMode = ThemeMode.dark;
        break;
      case ThemeMode.dark:
        newMode = ThemeMode.light;
        break;
      case ThemeMode.system:
      default:
        newMode = ThemeMode.light;
        break;
    }
    
    await saveThemeMode(newMode);
    return newMode;
  }
}