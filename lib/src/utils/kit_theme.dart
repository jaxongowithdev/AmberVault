// CopperStill - Stillhouse theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color copper = Color(0xFFB87333);
  static const Color flame = Color(0xFFD97706);
  static const Color parchment = Color(0xFFF3E6D0);
  static const Color paper = Color(0xFFFBF6EE);
  static const Color ink = Color(0xFF1C1917);
  static const Color line = Color(0xFFD6C4A8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: copper,
        onPrimary: paper,
        secondary: flame,
        onSecondary: ink,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: parchment,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: paper,
        foregroundColor: ink,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        iconTheme: IconThemeData(color: copper),
      ),
      cardTheme: CardThemeData(
        color: parchment,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: copper,
        foregroundColor: paper,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: copper,
          foregroundColor: paper,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: parchment,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF1C1917);
    const card = Color(0xFF292524);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFB87333),
        onPrimary: Color(0xFFFBF6EE),
        secondary: Color(0xFFD97706),
        onSecondary: Color(0xFF1C1917),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFFBF6EE),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFFBF6EE),
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFFBF6EE),
        ),
      ),
    );
  }
}
