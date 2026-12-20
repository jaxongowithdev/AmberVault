// MapleCask - Sugarhouse theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color maple = Color(0xFFB45309);
  static const Color amber = Color(0xFFD97706);
  static const Color cream = Color(0xFFF6E7C1);
  static const Color paper = Color(0xFFFFF8EC);
  static const Color bark = Color(0xFF3F2A14);
  static const Color line = Color(0xFFE4C99A);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Avenir Next',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: maple,
        onPrimary: paper,
        secondary: amber,
        onSecondary: bark,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: cream,
        onSurface: bark,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: maple,
        foregroundColor: paper,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Avenir Next',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: paper,
        ),
        iconTheme: IconThemeData(color: paper),
      ),
      cardTheme: CardThemeData(
        color: cream,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: maple,
        foregroundColor: paper,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: maple,
          foregroundColor: paper,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: line),
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: maple,
        indicatorColor: Color(0xFFD97706),
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(
            fontFamily: 'Avenir Next',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: paper,
          ),
        ),
        iconTheme: WidgetStatePropertyAll(IconThemeData(color: paper)),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF2A1A0C);
    const card = Color(0xFF5C3410);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Avenir Next',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFF6E7C1),
        onPrimary: Color(0xFF2A1A0C),
        secondary: Color(0xFFD97706),
        onSecondary: Color(0xFF2A1A0C),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFFFF8EC),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFFFF8EC),
        titleTextStyle: TextStyle(
          fontFamily: 'Avenir Next',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFFFF8EC),
        ),
      ),
    );
  }
}
