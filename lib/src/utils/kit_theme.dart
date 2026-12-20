// AmberVault - Vault theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color forest = Color(0xFF143D2C);
  static const Color amber = Color(0xFFE0A106);
  static const Color cream = Color(0xFFF7F1E1);
  static const Color paper = Color(0xFFFFFBF3);
  static const Color ink = Color(0xFF1B241C);
  static const Color line = Color(0xFFD9CBA8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Optima',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: forest,
        onPrimary: cream,
        secondary: amber,
        onSecondary: ink,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: cream,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: forest,
        foregroundColor: cream,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Optima',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: cream,
        ),
        iconTheme: IconThemeData(color: amber),
      ),
      cardTheme: CardThemeData(
        color: cream,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(2)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: amber,
        foregroundColor: forest,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: forest,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(2),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(2),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF0E241A);
    const card = Color(0xFF173528);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Optima',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFE0A106),
        onPrimary: Color(0xFF143D2C),
        secondary: Color(0xFFF7F1E1),
        onSecondary: Color(0xFF143D2C),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF7F1E1),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF7F1E1),
        titleTextStyle: TextStyle(
          fontFamily: 'Optima',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF7F1E1),
        ),
      ),
    );
  }
}
