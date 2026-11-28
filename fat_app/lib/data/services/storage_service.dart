import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  // Generic methods
  Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  bool getBool(String key, {bool defaultValue = false}) {
    return _prefs.getBool(key) ?? defaultValue;
  }

  Future<bool> setInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }

  int getInt(String key, {int defaultValue = 0}) {
    return _prefs.getInt(key) ?? defaultValue;
  }

  Future<bool> setDouble(String key, double value) async {
    return await _prefs.setDouble(key, value);
  }

  double getDouble(String key, {double defaultValue = 0.0}) {
    return _prefs.getDouble(key) ?? defaultValue;
  }

  Future<bool> setStringList(String key, List<String> value) async {
    return await _prefs.setStringList(key, value);
  }

  List<String> getStringList(String key) {
    return _prefs.getStringList(key) ?? [];
  }

  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }

  Future<bool> clear() async {
    return await _prefs.clear();
  }

  bool containsKey(String key) {
    return _prefs.containsKey(key);
  }

  // Cache methods
  Future<bool> cacheData(String key, Map<String, dynamic> data) async {
    final jsonString = json.encode({
      'data': data,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
    return await setString(key, jsonString);
  }

  Map<String, dynamic>? getCachedData(String key, {int? maxAgeHours, bool ignoreExpiry = false}) {
    final jsonString = getString(key);
    if (jsonString == null) return null;

    try {
      final cached = json.decode(jsonString);
      if (!ignoreExpiry) {
        final timestamp = cached['timestamp'] as int;
        final cacheAge = DateTime.now().millisecondsSinceEpoch - timestamp;
        final maxAge = (maxAgeHours ?? AppConstants.defaultPageSize) * 60 * 60 * 1000;
        if (cacheAge > maxAge) {
          remove(key);
          return null;
        }
      }
      return cached['data'] as Map<String, dynamic>;
    } catch (e) {
      remove(key);
      return null;
    }
  }

  // App-specific methods
  ThemeMode getThemeMode() {
    final themeString = getString(AppConstants.themeKey);
    switch (themeString) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<bool> setThemeMode(ThemeMode themeMode) async {
    String themeString;
    switch (themeMode) {
      case ThemeMode.light:
        themeString = 'light';
        break;
      case ThemeMode.dark:
        themeString = 'dark';
        break;
      case ThemeMode.system:
        themeString = 'system';
        break;
    }
    return await setString(AppConstants.themeKey, themeString);
  }

  String getLanguageCode() {
    return getString(AppConstants.languageKey) ?? 'fr';
  }

  Future<bool> setLanguageCode(String languageCode) async {
    return await setString(AppConstants.languageKey, languageCode);
  }

  bool areNotificationsEnabled() {
    return getBool(AppConstants.notificationsKey, defaultValue: true);
  }

  Future<bool> setNotificationsEnabled(bool enabled) async {
    return await setBool(AppConstants.notificationsKey, enabled);
  }

  bool isFirstLaunch() {
    return getBool(AppConstants.firstLaunchKey, defaultValue: true);
  }

  Future<bool> setFirstLaunch(bool isFirst) async {
    return await setBool(AppConstants.firstLaunchKey, isFirst);
  }

  Map<String, dynamic> getUserPreferences() {
    final prefsString = getString(AppConstants.userPreferencesKey);
    if (prefsString == null) return {};
    
    try {
      return json.decode(prefsString) as Map<String, dynamic>;
    } catch (e) {
      return {};
    }
  }

  Future<bool> setUserPreferences(Map<String, dynamic> preferences) async {
    final prefsString = json.encode(preferences);
    return await setString(AppConstants.userPreferencesKey, prefsString);
  }
}
