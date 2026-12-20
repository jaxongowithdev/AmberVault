// ReedHarbor - Dock theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color navy = Color(0xFF0B1F3A);
  static const Color tide = Color(0xFF1F6F8B);
  static const Color foam = Color(0xFF7FDBDA);
  static const Color sand = Color(0xFFF3E6C8);
  static const Color hull = Color(0xFF16324F);
  static const Color line = Color(0xFFD5C7A3);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: sand,
      fontFamily: 'Gill Sans',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: navy,
        onPrimary: sand,
        secondary: tide,
        onSecondary: Colors.white,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: Color(0xFFFFF8EA),
        onSurface: navy,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: navy,
        foregroundColor: sand,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Gill Sans',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: sand,
        ),
        iconTheme: IconThemeData(color: sand),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFFFFF8EA),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: tide,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: sand,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFF8EA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF071422);
    const card = Color(0xFF16324F);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Gill Sans',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF7FDBDA),
        onPrimary: Color(0xFF071422),
        secondary: Color(0xFF1F6F8B),
        onSecondary: Colors.white,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF3E6C8),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF3E6C8),
        titleTextStyle: TextStyle(
          fontFamily: 'Gill Sans',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF3E6C8),
        ),
      ),
    );
  }
}
