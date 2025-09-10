import 'package:flutter/material.dart';

abstract class LanguageEvent {}

class LoadLanguageEvent extends LanguageEvent {}

class ChangeLanguageEvent extends LanguageEvent {
  final Locale locale;

  ChangeLanguageEvent({required this.locale});
}
