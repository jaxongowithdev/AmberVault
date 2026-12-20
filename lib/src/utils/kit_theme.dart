// OrchardBin - Grove theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color grove = Color(0xFF2F5D3A);
  static const Color apple = Color(0xFFC23B22);
  static const Color leaf = Color(0xFFD7E4C8);
  static const Color blossom = Color(0xFFF6EFE4);
  static const Color bark = Color(0xFF5C5346);
  static const Color line = Color(0xFFC9D4B8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: blossom,
      fontFamily: 'Didot',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: grove,
        onPrimary: blossom,
        secondary: apple,
        onSecondary: Colors.white,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: leaf,
        onSurface: grove,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: blossom,
        foregroundColor: grove,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Didot',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: grove,
        ),
        iconTheme: IconThemeData(color: grove),
      ),
      cardTheme: CardThemeData(
        color: leaf,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: apple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: apple,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: leaf,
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
    const night = Color(0xFF1A2A1E);
    const card = Color(0xFF2F5D3A);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Didot',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFD7E4C8),
        onPrimary: Color(0xFF1A2A1E),
        secondary: Color(0xFFC23B22),
        onSecondary: Colors.white,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF6EFE4),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF6EFE4),
        titleTextStyle: TextStyle(
          fontFamily: 'Didot',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF6EFE4),
        ),
      ),
    );
  }
}
