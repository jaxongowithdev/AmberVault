// ClayNest - Nest theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color slate = Color(0xFF2C3338);
  static const Color terracotta = Color(0xFFC45C26);
  static const Color clay = Color(0xFFE8D5C4);
  static const Color cream = Color(0xFFF7F1EA);
  static const Color ash = Color(0xFF6B5E55);
  static const Color line = Color(0xFFD7C4B4);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Hoefler Text',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: slate,
        onPrimary: cream,
        secondary: terracotta,
        onSecondary: Colors.white,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: clay,
        onSurface: slate,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: slate,
        foregroundColor: cream,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Hoefler Text',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: cream,
        ),
        iconTheme: IconThemeData(color: cream),
      ),
      cardTheme: CardThemeData(
        color: clay,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: terracotta,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: terracotta,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: clay,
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
    const night = Color(0xFF1B2023);
    const card = Color(0xFF2C3338);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Hoefler Text',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFE8D5C4),
        onPrimary: Color(0xFF1B2023),
        secondary: Color(0xFFC45C26),
        onSecondary: Colors.white,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF7F1EA),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF7F1EA),
        titleTextStyle: TextStyle(
          fontFamily: 'Hoefler Text',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF7F1EA),
        ),
      ),
    );
  }
}
