import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeInitial());

  void setThemeMode(ThemeMode themeMode) {
    if (state.themeMode == themeMode) return;
    emit(ThemeChanged(themeMode));
  }

  void toggleTheme() {
    setThemeMode(
      state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark,
    );
  }
}
