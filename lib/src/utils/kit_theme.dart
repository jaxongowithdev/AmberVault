// TrayBook - Lab theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color moss = Color(0xFFE8A317);
  static const Color clay = Color(0xFFE8A317);
  static const Color cream = Color(0xFF1A120C);
  static const Color paper = Color(0xFF2A1C12);
  static const Color ink = Color(0xFFF3E6C8);
  static const Color line = Color(0xFF3A2A22);

  static const Color statusAvailable = Color(0xFFE8A317);
  static const Color statusRented = Color(0xFFE07A5F);
  static const Color statusOverdue = Color(0xFFB42318);
  static const Color statusMaintenance = Color(0xFF8A7560);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Baskerville',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: moss,
        onPrimary: Color(0xFF1A120C),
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
        backgroundColor: cream,
        foregroundColor: moss,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Baskerville',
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
          borderRadius: BorderRadius.all(Radius.circular(4)),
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
          foregroundColor: const Color(0xFF1A120C),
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
    const night = Color(0xFF100C09);
    const card = Color(0xFF241810);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Baskerville',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFE8A317),
        onPrimary: Color(0xFFF3E6C8),
        secondary: Color(0xFF3A2A22),
        onSecondary: Color(0xFFF3E6C8),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFF1A120C),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFF1A120C),
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Baskerville',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1A120C),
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
          backgroundColor: const Color(0xFFE8A317),
          foregroundColor: const Color(0xFFF3E6C8),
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
