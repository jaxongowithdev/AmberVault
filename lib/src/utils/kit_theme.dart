// SeedVault - Vault theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color forest = Color(0xFF1F3D2B);
  static const Color gold = Color(0xFFC9A227);
  static const Color parchment = Color(0xFFF4EBD8);
  static const Color cream = Color(0xFFFBF6EA);
  static const Color soil = Color(0xFF5C4632);
  static const Color line = Color(0xFFD8C9A4);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Optima',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: forest,
        onPrimary: cream,
        secondary: gold,
        onSecondary: forest,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: parchment,
        onSurface: forest,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cream,
        foregroundColor: forest,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Optima',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: forest,
        ),
        iconTheme: IconThemeData(color: forest),
      ),
      cardTheme: CardThemeData(
        color: parchment,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: gold,
        foregroundColor: forest,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: forest,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: parchment,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF122018);
    const card = Color(0xFF1F3D2B);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Optima',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFC9A227),
        onPrimary: Color(0xFF122018),
        secondary: Color(0xFFF4EBD8),
        onSecondary: Color(0xFF122018),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFFBF6EA),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFFBF6EA),
        titleTextStyle: TextStyle(
          fontFamily: 'Optima',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFFBF6EA),
        ),
      ),
    );
  }
}
