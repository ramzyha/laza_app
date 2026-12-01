import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_style.dart';

class ThemeApp {
  // 1. الثيم النهاري (Light Theme)
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.white,
      primaryColor: const Color(0xFF9775FA),
      cardColor: const Color(0xFFF5F6FA),
      fontFamily: GoogleFonts.cairo().fontFamily,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: AppStyle.heading2.copyWith(color: Colors.black),
      ),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF9775FA),
        surface: Color(0xFFF5F6FA),
      ),
    );
  }

  // 2. الثيم الليلي (Dark Theme)
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF1B262C),
      primaryColor: const Color(0xFF9775FA),
      cardColor: const Color(0xFF222E34),
      fontFamily: GoogleFonts.cairo().fontFamily,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF1B262C),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: AppStyle.heading2.copyWith(color: Colors.white),
      ),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF9775FA),
        surface: Color(0xFF222E34),
      ),
    );
  }
}
