// StemBook - Cooler theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color moss = Color(0xFF3F6B56);
  static const Color clay = Color(0xFFC46B7A);
  static const Color cream = Color(0xFFF7F6F3);
  static const Color paper = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF243028);
  static const Color line = Color(0xFFE4DDD4);

  static const Color statusAvailable = Color(0xFF3F6B56);
  static const Color statusRented = Color(0xFFC46B7A);
  static const Color statusOverdue = Color(0xFFB42318);
  static const Color statusMaintenance = Color(0xFF8C8478);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Didot',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: moss,
        onPrimary: Color(0xFFF7F6F3),
        secondary: clay,
        onSecondary: Colors.white,
        error: Color(0xFFB42318),
        onError: Colors.white,
        surface: paper,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cream,
        foregroundColor: moss,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Didot',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: moss,
        ),
      ),
      cardTheme: CardThemeData(
        color: paper,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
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
          foregroundColor: const Color(0xFFF7F6F3),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: paper,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFFF7F6F3);
    const card = Color(0xFF2A3330);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Didot',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF3F6B56),
        onPrimary: Color(0xFF243028),
        secondary: Color(0xFFE4DDD4),
        onSecondary: Color(0xFF243028),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF7F6F3),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF7F6F3),
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Didot',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF7F6F3),
        ),
      ),
      cardTheme: const CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3F6B56),
          foregroundColor: const Color(0xFF243028),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
