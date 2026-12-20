// BrassBay - Bench theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color navy = Color(0xFF0B1F3A);
  static const Color brass = Color(0xFFC9A227);
  static const Color ivory = Color(0xFFF7F1E3);
  static const Color paper = Color(0xFFFFFBF2);
  static const Color ink = Color(0xFF0B1F3A);
  static const Color line = Color(0xFFD9CBA3);

  static const Color statusAvailable = Color(0xFF2F6B4F);
  static const Color statusRented = Color(0xFFC9A227);
  static const Color statusOverdue = Color(0xFFB42318);
  static const Color statusMaintenance = Color(0xFF6B7280);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ivory,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: navy,
        onPrimary: ivory,
        secondary: brass,
        onSecondary: navy,
        error: Color(0xFFB42318),
        onError: Colors.white,
        surface: paper,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: navy,
        foregroundColor: ivory,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: ivory,
        ),
      ),
      cardTheme: CardThemeData(
        color: paper,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      listTileTheme: const ListTileThemeData(iconColor: navy),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: brass,
        foregroundColor: navy,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: ivory,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: paper,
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
    const night = Color(0xFF081526);
    const card = Color(0xFF12243C);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFC9A227),
        onPrimary: Color(0xFF0B1F3A),
        secondary: Color(0xFFD9CBA3),
        onSecondary: Color(0xFF0B1F3A),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF7F1E3),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF7F1E3),
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF7F1E3),
        ),
      ),
      cardTheme: const CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFC9A227),
          foregroundColor: const Color(0xFF0B1F3A),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}
