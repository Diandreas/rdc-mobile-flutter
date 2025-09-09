import 'package:flutter/material.dart';

abstract class ThemeState {
  final ThemeMode themeMode;

  const ThemeState({required this.themeMode});
}

class ThemeInitial extends ThemeState {
  const ThemeInitial() : super(themeMode: ThemeMode.system);
}

class ThemeLoaded extends ThemeState {
  const ThemeLoaded({required super.themeMode});

  bool get isDarkMode => themeMode == ThemeMode.dark;
  bool get isLightMode => themeMode == ThemeMode.light;
  bool get isSystemMode => themeMode == ThemeMode.system;
}