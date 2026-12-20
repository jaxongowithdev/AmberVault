// FlintMill - Millhouse theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color mill = Color(0xFF5C5346);
  static const Color wheat = Color(0xFFC4A35A);
  static const Color stone = Color(0xFFE7E1D6);
  static const Color paper = Color(0xFFF6F3EC);
  static const Color ink = Color(0xFF2A2723);
  static const Color line = Color(0xFFC9C0B2);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Gill Sans',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: mill,
        onPrimary: paper,
        secondary: wheat,
        onSecondary: ink,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: stone,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: mill,
        foregroundColor: paper,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Gill Sans',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: paper,
        ),
        iconTheme: IconThemeData(color: paper),
      ),
      cardTheme: CardThemeData(
        color: stone,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: wheat,
        foregroundColor: ink,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: mill,
          foregroundColor: paper,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: stone,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: line),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: mill,
        indicatorColor: wheat,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Gill Sans',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? wheat : const Color(0xFFD9D2C5),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? ink : const Color(0xFFD9D2C5));
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF2A2723);
    const card = Color(0xFF3A3530);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Gill Sans',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFC4A35A),
        onPrimary: Color(0xFF2A2723),
        secondary: Color(0xFFE7E1D6),
        onSecondary: Color(0xFF2A2723),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFF6F3EC),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFF6F3EC),
        titleTextStyle: TextStyle(
          fontFamily: 'Gill Sans',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF6F3EC),
        ),
      ),
    );
  }
}
