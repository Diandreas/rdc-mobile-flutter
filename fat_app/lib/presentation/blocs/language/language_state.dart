import 'package:flutter/material.dart';

abstract class LanguageState {
  final Locale locale;

  const LanguageState({required this.locale});
}

class LanguageInitial extends LanguageState {
  const LanguageInitial() : super(locale: const Locale('fr'));
}

class LanguageLoaded extends LanguageState {
  const LanguageLoaded({required super.locale});
}
