import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/services/theme_service.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemeService _themeService;

  ThemeBloc({required ThemeService themeService})
      : _themeService = themeService,
        super(const ThemeInitial()) {
    on<LoadThemeEvent>(_onLoadTheme);
    on<ToggleThemeEvent>(_onToggleTheme);
    on<SetThemeEvent>(_onSetTheme);
  }

  void _onLoadTheme(LoadThemeEvent event, Emitter<ThemeState> emit) {
    final themeMode = _themeService.getThemeMode();
    emit(ThemeLoaded(themeMode: themeMode));
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeState> emit) async {
    try {
      final newThemeMode = await _themeService.toggleTheme();
      emit(ThemeLoaded(themeMode: newThemeMode));
    } catch (e) {
      // En cas d'erreur, on garde le thème actuel
      emit(ThemeLoaded(themeMode: state.themeMode));
    }
  }

  void _onSetTheme(SetThemeEvent event, Emitter<ThemeState> emit) async {
    try {
      await _themeService.saveThemeMode(event.themeMode);
      emit(ThemeLoaded(themeMode: event.themeMode));
    } catch (e) {
      // En cas d'erreur, on garde le thème actuel
      emit(ThemeLoaded(themeMode: state.themeMode));
    }
  }
}