// LoomYard - Floor theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color indigo = Color(0xFF2C2150);
  static const Color plum = Color(0xFF6B3FA0);
  static const Color thread = Color(0xFFC9B6E4);
  static const Color cream = Color(0xFFF4EFE4);
  static const Color walnut = Color(0xFF5A4632);
  static const Color line = Color(0xFFDDD2C0);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: indigo,
        onPrimary: cream,
        secondary: plum,
        onSecondary: Colors.white,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: Color(0xFFFFFBF4),
        onSurface: indigo,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cream,
        foregroundColor: indigo,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: indigo,
        ),
        iconTheme: IconThemeData(color: indigo),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFFFFFBF4),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: plum,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: indigo,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFFBF4),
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
    const night = Color(0xFF161126);
    const card = Color(0xFF2C2150);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFC9B6E4),
        onPrimary: Color(0xFF161126),
        secondary: Color(0xFF6B3FA0),
        onSecondary: Colors.white,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF4EFE4),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF4EFE4),
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF4EFE4),
        ),
      ),
    );
  }
}
