// QuiltBay - Loft theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color burgundy = Color(0xFF6B1D3A);
  static const Color teal = Color(0xFF1F7A6B);
  static const Color cream = Color(0xFFF6EFE4);
  static const Color paper = Color(0xFFFFFBF6);
  static const Color gold = Color(0xFFD4A017);
  static const Color line = Color(0xFFE2D3C0);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: burgundy,
        onPrimary: cream,
        secondary: teal,
        onSecondary: Colors.white,
        error: Color(0xFFB42318),
        onError: Colors.white,
        surface: paper,
        onSurface: burgundy,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cream,
        foregroundColor: burgundy,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: burgundy,
        ),
      ),
      cardTheme: CardThemeData(
        color: paper,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(28)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: burgundy,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: paper,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF2A1018);
    const card = Color(0xFF3A1A26);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFF6EFE4),
        onPrimary: Color(0xFF6B1D3A),
        secondary: Color(0xFF1F7A6B),
        onSecondary: Colors.white,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF6EFE4),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF6EFE4),
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF6EFE4),
        ),
      ),
    );
  }
}
