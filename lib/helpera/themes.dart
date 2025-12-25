import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Themes {
  static final light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.light,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(),
    checkboxTheme: CheckboxThemeData(
      fillColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return Colors.deepPurple;
        }
        return null; // Default transparent (shows border)
      }),
      checkColor: MaterialStateProperty.all(Colors.white),
      side: const BorderSide(color: Colors.deepPurple, width: 2),
    ),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black, // Pure black as seen in screenshot
    cardColor: const Color(
      0xFF1C1C1E,
    ), // Dark grey card color (iOS style dark mode)
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6750A4), // M3 Purple
      brightness: Brightness.dark,
      surface: const Color(0xFF1C1C1E),
      primary: const Color(0xFFD0BCFF), // Light purple for text/icons
      secondary: const Color(0xFFCCC2DC),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
    checkboxTheme: CheckboxThemeData(
      fillColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return const Color(0xFF6750A4); // Deep Purple fill (M3 Seed Color)
        }
        return null;
      }),
      checkColor: MaterialStateProperty.all(Colors.white), // White checkmark
      side: const BorderSide(color: Color(0xFF938F99), width: 2),
    ),
    radioTheme: RadioThemeData(
      fillColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return const Color(0xFFD0BCFF); // Purple radio
        }
        return const Color(0xFF938F99); // Grey unselected
      }),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return const Color(0xFF381E72); // Dark thumb
        }
        return const Color(0xFF938F99); // Grey thumb
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return const Color(0xFFD0BCFF); // Light purple track
        }
        return const Color(0xFF36343B); // Dark track
      }),
    ),
  );
}
