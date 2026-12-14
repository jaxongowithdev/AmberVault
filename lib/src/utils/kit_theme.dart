// ShuttleBay - Shed theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color moss = Color(0xFF243056);
  static const Color clay = Color(0xFFB55233);
  static const Color cream = Color(0xFFF6F1E7);
  static const Color paper = Color(0xFFFBF8F3);
  static const Color ink = Color(0xFF243056);
  static const Color line = Color(0xFFE4DDD2);

  static const Color statusAvailable = Color(0xFF2F6B56);
  static const Color statusRented = Color(0xFFB55233);
  static const Color statusOverdue = Color(0xFFB42318);
  static const Color statusMaintenance = Color(0xFF8A8494);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Iowan Old Style',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: moss,
        onPrimary: Colors.white,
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
          fontFamily: 'Iowan Old Style',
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
          foregroundColor: Colors.white,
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
    const night = Color(0xFF14182A);
    const card = Color(0xFF1E2744);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Iowan Old Style',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFE7C4B0),
        onPrimary: Color(0xFF243056),
        secondary: Color(0xFFE7B8A8),
        onSecondary: Color(0xFF2A2030),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF6F1E7),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF6F1E7),
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Iowan Old Style',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF6F1E7),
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
          backgroundColor: const Color(0xFFE7C4B0),
          foregroundColor: const Color(0xFF243056),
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
