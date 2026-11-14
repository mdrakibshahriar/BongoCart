import 'package:flutter/material.dart';
import 'package:bongocart/core/theme/app_palette.dart';

class AppTheme {
  static borderDark([Color color = AppPalette.borderColor]) =>
      OutlineInputBorder(
        borderSide: BorderSide(color: color, width: 3),
        borderRadius: BorderRadius.circular(10),
      );

  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPalette.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(27),
      border: borderDark(),
      enabledBorder: borderDark(),
      focusedBorder: borderDark(AppPalette.gradient2),
      errorBorder: borderDark(AppPalette.errorColor),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppPalette.backgroundColor,
      centerTitle: true,
    ),
    chipTheme: const ChipThemeData(
      color: WidgetStatePropertyAll(AppPalette.backgroundColor),
      side: BorderSide.none,
    ),
  );
  static borderLight([Color color = AppPalette.borderColorLight]) =>
      OutlineInputBorder(
        borderSide: BorderSide(color: color, width: 3),
        borderRadius: BorderRadius.circular(10),
      );
  static final lightThemeMode = ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppPalette.whiteColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(27),
      border: borderLight(),
      enabledBorder: borderLight(),
      focusedBorder: borderLight(AppPalette.gradient2),
      errorBorder: borderLight(AppPalette.errorColor),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppPalette.whiteColor,
      centerTitle: true,
    ),
    chipTheme: const ChipThemeData(
      color: WidgetStatePropertyAll(AppPalette.backgroundColor),
      side: BorderSide.none,
    ),
  );
}
