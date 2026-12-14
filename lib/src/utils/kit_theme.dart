// BeatBook - Bench theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color moss = Color(0xFF14213D);
  static const Color clay = Color(0xFFB08D57);
  static const Color cream = Color(0xFFF6F1E6);
  static const Color paper = Color(0xFFFFFCF7);
  static const Color ink = Color(0xFF14213D);
  static const Color line = Color(0xFFE3D9C8);

  static const Color statusAvailable = Color(0xFF1F6B4A);
  static const Color statusRented = Color(0xFFC45C26);
  static const Color statusOverdue = Color(0xFFB42318);
  static const Color statusMaintenance = Color(0xFF8A8178);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Helvetica Neue',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: moss,
        onPrimary: Color(0xFFF6F1E6),
        secondary: clay,
        onSecondary: Colors.white,
        error: Color(0xFFB42318),
        onError: Colors.white,
        surface: paper,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: moss,
        foregroundColor: paper,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Helvetica Neue',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: paper,
          letterSpacing: 0.4,
        ),
      ),
      cardTheme: CardThemeData(
        color: paper,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(2)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      listTileTheme: const ListTileThemeData(iconColor: moss),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: clay,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: moss,
          foregroundColor: const Color(0xFFF6F1E6),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: paper,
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
    const night = Color(0xFFF6F1E6);
    const card = Color(0xFF2A3330);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Helvetica Neue',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF14213D),
        onPrimary: Color(0xFF14213D),
        secondary: Color(0xFFE3D9C8),
        onSecondary: Color(0xFF14213D),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF6F1E6),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF6F1E6),
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Helvetica Neue',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF6F1E6),
        ),
      ),
      cardTheme: const CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(2)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF14213D),
          foregroundColor: const Color(0xFF14213D),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
