// WoolBin - Shed theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color moss = Color(0xFF2F4A3A);
  static const Color rust = Color(0xFFB85C38);
  static const Color fleece = Color(0xFFF6F0E4);
  static const Color cream = Color(0xFFFBF7EF);
  static const Color bark = Color(0xFF5A4636);
  static const Color line = Color(0xFFD9CBB4);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Baskerville',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: moss,
        onPrimary: cream,
        secondary: rust,
        onSecondary: Colors.white,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: fleece,
        onSurface: moss,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: moss,
        foregroundColor: cream,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Baskerville',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: cream,
        ),
        iconTheme: IconThemeData(color: cream),
      ),
      cardTheme: CardThemeData(
        color: fleece,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: rust,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: moss,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fleece,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF17241C);
    const card = Color(0xFF2F4A3A);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Baskerville',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFF6F0E4),
        onPrimary: Color(0xFF17241C),
        secondary: Color(0xFFB85C38),
        onSecondary: Colors.white,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFFBF7EF),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFFBF7EF),
        titleTextStyle: TextStyle(
          fontFamily: 'Baskerville',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFFBF7EF),
        ),
      ),
    );
  }
}
