import 'package:flutter/material.dart';

class QuoteColors {
  static const plum = Color(0xFF4C1D95);
  static const soft = Color(0xFF7C3AED);
  static const mist = Color(0xFFF5F3FF);
  static const ink = Color(0xFF2E1065);
  static const muted = Color(0xFF6B7280);
  static const cream = Color(0xFFFDE68A);
}

ThemeData buildQuoteTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: QuoteColors.plum,
      brightness: Brightness.light,
      primary: QuoteColors.plum,
      onPrimary: Colors.white,
      secondary: QuoteColors.cream,
      surface: QuoteColors.mist,
    ),
    scaffoldBackgroundColor: QuoteColors.mist,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: QuoteColors.plum,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: QuoteColors.plum,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      ),
    ),
  );
}
