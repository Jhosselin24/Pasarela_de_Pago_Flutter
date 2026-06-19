import 'package:flutter/material.dart';

class NeonColors {
  static const bg        = Color(0xFF0A0008);
  static const bgCard    = Color(0xFF150011);
  static const primary   = Color(0xFFFF2D78);
  static const primaryGlow = Color(0xFFFF6FA8);
  static const accent    = Color(0xFFCC00FF);
  static const textWhite = Color(0xFFF0E6FF);
  static const textMuted = Color(0xFF9A7AA0);
  static const success   = Color(0xFF00FFB2);
  static const error     = Color(0xFFFF2D78);
}

class NeonTheme {
  static ThemeData get theme => ThemeData(
    scaffoldBackgroundColor: NeonColors.bg,
    colorScheme: ColorScheme.dark(
      primary: NeonColors.primary,
      secondary: NeonColors.accent,
      surface: NeonColors.bgCard,
    ),
    fontFamily: 'monospace',
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: NeonColors.bg,
      centerTitle: true,
      iconTheme: IconThemeData(color: NeonColors.primary),
    ),
  );
}