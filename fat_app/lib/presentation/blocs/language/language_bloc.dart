import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/services/language_service.dart';
import 'language_event.dart';
import 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  final LanguageService _languageService;

  LanguageBloc({required LanguageService languageService})
      : _languageService = languageService,
        super(const LanguageInitial()) {
    on<LoadLanguageEvent>(_onLoadLanguage);
    on<ChangeLanguageEvent>(_onChangeLanguage);
  }

  void _onLoadLanguage(LoadLanguageEvent event, Emitter<LanguageState> emit) {
    final locale = _languageService.getLanguage();
    emit(LanguageLoaded(locale: locale));
  }

  void _onChangeLanguage(ChangeLanguageEvent event, Emitter<LanguageState> emit) async {
    await _languageService.saveLanguage(event.locale);
    emit(LanguageLoaded(locale: event.locale));
  }
}
