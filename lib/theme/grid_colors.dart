import 'package:flutter/material.dart';

/// Paleta Organic Bolsa App — inspirada em sustentabilidade e crescimento
/// Sage (verde-acinzentado) + Sand (areia) + Growth (crescimento) + Decline (queda)
class GridColors {
  // Cores principais — Organic Palette
  static const Color sage = Color(0xFF8B9D83);        // Verde-acinzentado (primary)
  static const Color sand = Color(0xFFE8DCC7);        // Areia/bege (surface)
  static const Color growth = Color(0xFF606C38);      // Verde escuro (positive/lucro)
  static const Color decline = Color(0xFFC66B3D);     // Laranja-avermelhado (negative/perda)

  // Neutros e contraste
  static const Color darkSage = Color(0xFF4A5F4A);    // Mais escuro que sage
  static const Color lightSand = Color(0xFFF5EFE5);   // Mais claro que sand
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF121212);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey200 = Color(0xFFEEEEEE);

  // Estados e feedback
  static const Color errorRed = Color(0xFFD32F2F);
  static const Color warningOrange = Color(0xFFFFA726);
  static const Color successGreen = Color(0xFF388E3C);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundCard = Color(0xFFFFFFFF);

  // Tipografia
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);

  // Theme data
  static ThemeData buildTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: sage,
        secondary: growth,
        tertiary: sand,
        error: errorRed,
        background: backgroundLight,
        surface: sand,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: sage,
        foregroundColor: white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: backgroundCard,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightSand,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: sage),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: grey400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: sage, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: sage,
          foregroundColor: white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: textSecondary,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: textHint,
        ),
      ),
    );
  }
}
