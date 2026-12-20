// LinenPress - Press theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color navy = Color(0xFF1F3A5F);
  static const Color flax = Color(0xFFC4A574);
  static const Color linen = Color(0xFFEFE6D6);
  static const Color paper = Color(0xFFF7F3EA);
  static const Color ink = Color(0xFF2C2C2C);
  static const Color line = Color(0xFFD5CBB8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'American Typewriter',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: navy,
        onPrimary: paper,
        secondary: flax,
        onSecondary: navy,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: linen,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: navy,
        foregroundColor: paper,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'American Typewriter',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: paper,
        ),
        iconTheme: IconThemeData(color: paper),
      ),
      cardTheme: CardThemeData(
        color: linen,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(2)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: navy,
        foregroundColor: paper,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: paper,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: linen,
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
    const night = Color(0xFF121A24);
    const card = Color(0xFF1F3A5F);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'American Typewriter',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFEFE6D6),
        onPrimary: Color(0xFF121A24),
        secondary: Color(0xFFC4A574),
        onSecondary: Color(0xFF121A24),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF7F3EA),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF7F3EA),
        titleTextStyle: TextStyle(
          fontFamily: 'American Typewriter',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF7F3EA),
        ),
      ),
    );
  }
}
