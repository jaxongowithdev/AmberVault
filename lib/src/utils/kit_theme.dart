// TideBin - Tide theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color tide = Color(0xFF0E5C6B);
  static const Color foam = Color(0xFF7EC8C3);
  static const Color sand = Color(0xFFE8D7B8);
  static const Color paper = Color(0xFFF4F7F6);
  static const Color ink = Color(0xFF16343A);
  static const Color line = Color(0xFFC5D5D2);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Trebuchet MS',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: tide,
        onPrimary: paper,
        secondary: foam,
        onSecondary: ink,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: sand,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: paper,
        foregroundColor: tide,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Trebuchet MS',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: tide,
        ),
        iconTheme: IconThemeData(color: tide),
      ),
      cardTheme: CardThemeData(
        color: sand,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: tide,
        foregroundColor: paper,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: tide,
          foregroundColor: paper,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: sand,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF0B2429);
    const card = Color(0xFF0E5C6B);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Trebuchet MS',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF7EC8C3),
        onPrimary: Color(0xFF0B2429),
        secondary: Color(0xFFE8D7B8),
        onSecondary: Color(0xFF0B2429),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF4F7F6),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF4F7F6),
        titleTextStyle: TextStyle(
          fontFamily: 'Trebuchet MS',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF4F7F6),
        ),
      ),
    );
  }
}
