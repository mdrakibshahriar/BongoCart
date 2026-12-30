import 'package:flutter/material.dart';
import 'package:bongocart/core/theme/app_palette.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract final class AppTheme {
  static const double _radius = 14;
  static const double _buttonRadius = 12;

  static RoundedRectangleBorder _roundedShape([double radius = _radius]) {
    return RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
  }

  static OutlineInputBorder _inputBorder(Color color, {double width = 1.3}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static final ThemeData lightThemeMode = _buildLightTheme();
  static final ThemeData darkThemeMode = _buildDarkTheme();

  static ThemeData _buildLightTheme() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.deepBlue,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppPalette.deepBlue,
          onPrimary: AppPalette.white,
          secondary: AppPalette.orange,
          onSecondary: AppPalette.white,
          surface: AppPalette.lightSurface,
          onSurface: AppPalette.lightText,
          error: AppPalette.error,
          onError: AppPalette.white,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.lightBackground,
      canvasColor: AppPalette.lightSurface,
      dividerColor: AppPalette.lightBorder,
      textTheme: ThemeData.light().textTheme.apply(
        bodyColor: AppPalette.lightText,
        displayColor: AppPalette.lightText,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppPalette.white,
        foregroundColor: AppPalette.deepBlue,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: AppPalette.deepBlue),
        titleTextStyle: TextStyle(
          color: AppPalette.deepBlue,
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.lightSurface,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 17.h),
        hintStyle: const TextStyle(color: AppPalette.lightMutedText),
        labelStyle: const TextStyle(color: AppPalette.lightMutedText),
        floatingLabelStyle: const TextStyle(
          color: AppPalette.deepBlue,
          fontWeight: FontWeight.w600,
        ),
        border: _inputBorder(AppPalette.lightBorder),
        enabledBorder: _inputBorder(AppPalette.lightBorder),
        focusedBorder: _inputBorder(AppPalette.deepBlue, width: 1.8.w),
        errorBorder: _inputBorder(AppPalette.error),
        focusedErrorBorder: _inputBorder(AppPalette.error, width: 1.8.w),
        disabledBorder: _inputBorder(AppPalette.lightBorder),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppPalette.deepBlue,
          foregroundColor: AppPalette.white,
          disabledBackgroundColor: AppPalette.lightBorder,
          disabledForegroundColor: AppPalette.lightMutedText,
          elevation: 0,
          minimumSize: Size(0, 50.h),
          padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 14.h),
          shape: _roundedShape(_buttonRadius),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppPalette.deepBlue,
          foregroundColor: AppPalette.white,
          minimumSize: Size(0, 48.h),
          shape: _roundedShape(_buttonRadius),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppPalette.deepBlue,
          side: const BorderSide(color: AppPalette.deepBlue, width: 1.2),
          minimumSize: Size(0, 48.h),
          shape: _roundedShape(_buttonRadius),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppPalette.deepBlue,
          shape: _roundedShape(10),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppPalette.lightSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 1,
        shadowColor: AppPalette.deepBlue.withValues(alpha: 0.06),
        margin: EdgeInsets.zero,
        shape: _roundedShape(),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppPalette.lightSurfaceVariant,
        selectedColor: AppPalette.orange.withValues(alpha: 0.14),
        disabledColor: AppPalette.lightSurfaceVariant,
        side: const BorderSide(color: AppPalette.lightBorder),
        shape: _roundedShape(9),
        labelStyle: const TextStyle(
          color: AppPalette.deepBlue,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(color: AppPalette.deepBlue),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppPalette.white,
        selectedItemColor: AppPalette.deepBlue,
        unselectedItemColor: AppPalette.lightMutedText,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        showUnselectedLabels: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppPalette.white,
        indicatorColor: AppPalette.orange.withValues(alpha: 0.16),
        elevation: 2,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppPalette.deepBlue
                : AppPalette.lightMutedText,
          );
        }),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppPalette.orange,
        foregroundColor: AppPalette.white,
        elevation: 3,
        shape: _roundedShape(16),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppPalette.white,
        surfaceTintColor: Colors.transparent,
        shape: _roundedShape(18),
        titleTextStyle: TextStyle(
          color: AppPalette.deepBlue,
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppPalette.deepBlueDark,
        contentTextStyle: const TextStyle(color: AppPalette.white),
        behavior: SnackBarBehavior.floating,
        shape: _roundedShape(10),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: AppPalette.white,
        surfaceTintColor: Colors.transparent,
        shape: _roundedShape(12),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: AppPalette.deepBlue,
        textColor: AppPalette.lightText,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.deepBlue
              : Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(AppPalette.white),
        side: const BorderSide(color: AppPalette.lightMutedText),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.deepBlue
              : AppPalette.lightMutedText;
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.white
              : AppPalette.lightMutedText;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.deepBlue
              : AppPalette.lightBorder;
        }),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppPalette.orange,
        linearTrackColor: AppPalette.lightSurfaceVariant,
        circularTrackColor: AppPalette.lightSurfaceVariant,
      ),
      dividerTheme: const DividerThemeData(
        color: AppPalette.lightBorder,
        thickness: 1,
        space: 1,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppPalette.deepBlue,
        selectionColor: Color(0x332F6DA8),
        selectionHandleColor: AppPalette.orange,
      ),
      iconTheme: const IconThemeData(color: AppPalette.deepBlue),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppPalette.deepBlueDark,
          borderRadius: BorderRadius.circular(8.r),
        ),
        textStyle: const TextStyle(color: AppPalette.white),
      ),
    );
  }

  static ThemeData _buildDarkTheme() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.orange,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppPalette.orange,
          onPrimary: AppPalette.white,
          secondary: AppPalette.orangeLight,
          onSecondary: AppPalette.deepBlueDark,
          surface: AppPalette.darkSurface,
          onSurface: AppPalette.darkText,
          error: const Color(0xFFFF7777),
          onError: AppPalette.darkBackground,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.darkBackground,
      canvasColor: AppPalette.darkSurface,
      dividerColor: AppPalette.darkBorder,
      textTheme: ThemeData.dark().textTheme.apply(
        bodyColor: AppPalette.darkText,
        displayColor: AppPalette.darkText,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppPalette.darkBackground,
        foregroundColor: AppPalette.darkText,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: AppPalette.darkText),
        titleTextStyle: TextStyle(
          color: AppPalette.darkText,
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.darkSurface,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 17.h),
        hintStyle: const TextStyle(color: AppPalette.darkMutedText),
        labelStyle: const TextStyle(color: AppPalette.darkMutedText),
        floatingLabelStyle: const TextStyle(
          color: AppPalette.orangeLight,
          fontWeight: FontWeight.w600,
        ),
        border: _inputBorder(AppPalette.darkBorder),
        enabledBorder: _inputBorder(AppPalette.darkBorder),
        focusedBorder: _inputBorder(AppPalette.orange, width: 1.8),
        errorBorder: _inputBorder(AppPalette.error),
        focusedErrorBorder: _inputBorder(AppPalette.error, width: 1.8),
        disabledBorder: _inputBorder(AppPalette.darkBorder),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppPalette.orange,
          foregroundColor: AppPalette.white,
          disabledBackgroundColor: AppPalette.darkBorder,
          disabledForegroundColor: AppPalette.darkMutedText,
          elevation: 0,
          minimumSize: Size(0, 50.h),
          padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 14.h),
          shape: _roundedShape(_buttonRadius),
          textStyle: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppPalette.orange,
          foregroundColor: AppPalette.white,
          minimumSize: Size(0, 48.h),
          shape: _roundedShape(_buttonRadius),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppPalette.orangeLight,
          side: const BorderSide(color: AppPalette.orange, width: 1.2),
          minimumSize: Size(0, 48.h),
          shape: _roundedShape(_buttonRadius),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppPalette.orangeLight,
          shape: _roundedShape(10),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppPalette.darkSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 1,
        shadowColor: Colors.black.withValues(alpha: 0.18),
        margin: EdgeInsets.zero,
        shape: _roundedShape(),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppPalette.darkSurfaceVariant,
        selectedColor: AppPalette.orange.withValues(alpha: 0.2),
        disabledColor: AppPalette.darkSurfaceVariant,
        side: const BorderSide(color: AppPalette.darkBorder),
        shape: _roundedShape(9),
        labelStyle: const TextStyle(
          color: AppPalette.darkText,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(color: AppPalette.darkText),
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppPalette.darkSurface,
        selectedItemColor: AppPalette.orange,
        unselectedItemColor: AppPalette.darkMutedText,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        showUnselectedLabels: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppPalette.darkSurface,
        indicatorColor: AppPalette.orange.withValues(alpha: 0.2),
        elevation: 2,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppPalette.orange
                : AppPalette.darkMutedText,
          );
        }),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppPalette.orange,
        foregroundColor: AppPalette.white,
        elevation: 3,
        shape: _roundedShape(16),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppPalette.darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: _roundedShape(18),
        titleTextStyle: TextStyle(
          color: AppPalette.darkText,
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppPalette.darkSurfaceVariant,
        contentTextStyle: const TextStyle(color: AppPalette.darkText),
        behavior: SnackBarBehavior.floating,
        shape: _roundedShape(10),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: AppPalette.darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: _roundedShape(12),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: AppPalette.orangeLight,
        textColor: AppPalette.darkText,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.orange
              : Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(AppPalette.white),
        side: const BorderSide(color: AppPalette.darkMutedText),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.orange
              : AppPalette.darkMutedText;
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.deepBlueDark
              : AppPalette.darkMutedText;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppPalette.orange
              : AppPalette.darkBorder;
        }),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppPalette.orange,
        linearTrackColor: AppPalette.darkSurfaceVariant,
        circularTrackColor: AppPalette.darkSurfaceVariant,
      ),
      dividerTheme: const DividerThemeData(
        color: AppPalette.darkBorder,
        thickness: 1,
        space: 1,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppPalette.orange,
        selectionColor: Color(0x66F56B0B),
        selectionHandleColor: AppPalette.orange,
      ),
      iconTheme: const IconThemeData(color: AppPalette.orangeLight),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppPalette.darkSurfaceVariant,
          borderRadius: BorderRadius.circular(8.r),
        ),
        textStyle: const TextStyle(color: AppPalette.darkText),
      ),
    );
  }
}
