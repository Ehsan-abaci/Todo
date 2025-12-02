import 'package:flutter/material.dart';

import '../core/managers/color_manager.dart';

class ThemeConfig {
  static ThemeData lightTheme() => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: ColorManager.primary),
    textTheme: TextTheme(
      headlineLarge: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
      bodyMedium: TextStyle(color: Colors.grey.shade800), // todo title
      bodySmall: TextStyle(color: Colors.grey.shade600), // Time text
    ),
    cardColor: Colors.grey.shade100,
    appBarTheme: const AppBarTheme(color: Colors.white, elevation: 0),
    scaffoldBackgroundColor: Colors.white,
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(50),
          topRight: Radius.circular(50),
        ),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      side: const BorderSide(color: Color(0xFFE8E8E8)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );

  static ThemeData darkTheme() => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: ColorManager.primary, brightness: Brightness.dark),
    cardColor: const Color(0xFF181818),
    appBarTheme: const AppBarTheme(color: Colors.black, elevation: 0),
    textTheme: TextTheme(
      headlineLarge: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      bodyMedium: TextStyle(color: Colors.grey.shade300), // todo title
      bodySmall: TextStyle(color: Colors.grey.shade400), // Time text
    ),
    scaffoldBackgroundColor: Colors.black,
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Color(0xFF181818),
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(50),
          topRight: Radius.circular(50),
        ),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1E1E1E),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
