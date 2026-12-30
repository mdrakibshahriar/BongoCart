import 'package:flutter/material.dart';

/// BongoCart brand colors and shared design tokens.
abstract final class AppPalette {
  // Brand colors taken from the BongoCart logo.
  static const Color deepBlue = Color(0xFF0B315F);
  static const Color deepBlueDark = Color(0xFF08264A);
  static const Color orange = Color(0xFFF56B0B);
  static const Color orangeDark = Color(0xFFE45B00);
  static const Color orangeLight = Color(0xFFFF8A3D);

  // Light theme surfaces.
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightBackground = Color(0xFFF7F9FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF0F3F8);
  static const Color lightBorder = Color(0xFFDCE3ED);
  static const Color lightText = Color(0xFF172B45);
  static const Color lightMutedText = Color(0xFF66758A);

  // Dark theme surfaces.
  static const Color darkBackground = Color(0xFF101B2A);
  static const Color darkSurface = Color(0xFF17263A);
  static const Color darkSurfaceVariant = Color(0xFF20334B);
  static const Color darkBorder = Color(0xFF34465D);
  static const Color darkText = Color(0xFFF3F6FA);
  static const Color darkMutedText = Color(0xFFB2BECD);

  // Semantic colors.
  static const Color success = Color(0xFF218653);
  static const Color warning = Color(0xFFE69A18);
  static const Color error = Color(0xFFD94343);
  static const Color info = Color(0xFF2878C7);

  // Compatibility aliases for the names in the previous palette.
  static const Color backgroundColor = darkBackground;
  static const Color gradient1 = deepBlue;
  static const Color gradient2 = orange;
  static const Color gradient3 = orangeLight;
  static const Color borderColor = darkBorder;
  static const Color borderColorLight = lightBorder;
  static const Color whiteColor = white;
  static const Color greyColor = Color(0xFF808B9A);
  static const Color errorColor = error;
  static const Color transparentColor = Colors.transparent;
}
