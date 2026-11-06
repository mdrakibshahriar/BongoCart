import 'package:flutter/material.dart';
import 'package:bongocart/core/theme/app_palette.dart';

class AppTheme {
  static border([Color color = AppPalette.borderColor]) => OutlineInputBorder(
    borderSide: BorderSide(color: color, width: 3),
    borderRadius: BorderRadius.circular(10),
  );
  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPalette.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(27),
      border: border(),
      enabledBorder: border(),
      focusedBorder: border(AppPalette.gradient2),
      errorBorder: border(AppPalette.errorColor),
    ),
    appBarTheme: AppBarTheme(backgroundColor: AppPalette.backgroundColor),
    chipTheme: const ChipThemeData(
      color: WidgetStatePropertyAll(AppPalette.backgroundColor),
      side: BorderSide.none,
    ),
  );
}
