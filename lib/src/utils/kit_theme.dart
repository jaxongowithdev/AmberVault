// PollenDesk - Yard theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color charcoal = Color(0xFF1C1914);
  static const Color honey = Color(0xFFE0A100);
  static const Color comb = Color(0xFFF2C14E);
  static const Color cream = Color(0xFFFFF6E4);
  static const Color bark = Color(0xFF5C4A32);
  static const Color line = Color(0xFFE6D3A8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Futura',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: charcoal,
        onPrimary: cream,
        secondary: honey,
        onSecondary: charcoal,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: Color(0xFFFFFBF2),
        onSurface: charcoal,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cream,
        foregroundColor: charcoal,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Futura',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: charcoal,
        ),
        iconTheme: IconThemeData(color: charcoal),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFFFFFBF2),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: honey,
        foregroundColor: charcoal,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: charcoal,
          foregroundColor: cream,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFFBF2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF12100C);
    const card = Color(0xFF2A241C);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Futura',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFF2C14E),
        onPrimary: Color(0xFF12100C),
        secondary: Color(0xFFE0A100),
        onSecondary: Color(0xFF12100C),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFFFF6E4),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFFFF6E4),
        titleTextStyle: TextStyle(
          fontFamily: 'Futura',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFFFF6E4),
        ),
      ),
    );
  }
}
