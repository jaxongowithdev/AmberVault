// EmberKiln - Hearth theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color charcoal = Color(0xFF1C1917);
  static const Color terracotta = Color(0xFFC2410C);
  static const Color clay = Color(0xFFF4E4D4);
  static const Color ash = Color(0xFFE7E5E4);
  static const Color ember = Color(0xFFEA580C);
  static const Color line = Color(0xFFD6D3D1);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: clay,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: charcoal,
        onPrimary: clay,
        secondary: terracotta,
        onSecondary: Colors.white,
        error: Color(0xFFB42318),
        onError: Colors.white,
        surface: Color(0xFFFFF7ED),
        onSurface: charcoal,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: charcoal,
        foregroundColor: clay,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: clay,
        ),
        iconTheme: IconThemeData(color: clay),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFFFFF7ED),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: terracotta,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4))),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: terracotta,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFF7ED),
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
    const night = Color(0xFF0C0A09);
    const card = Color(0xFF292524);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFF4E4D4),
        onPrimary: Color(0xFF1C1917),
        secondary: Color(0xFFEA580C),
        onSecondary: Colors.white,
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF4E4D4),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF4E4D4),
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF4E4D4),
        ),
      ),
    );
  }
}
