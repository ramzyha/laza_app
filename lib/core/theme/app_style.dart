import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyle {
  static TextStyle get heading1 => GoogleFonts.cairo(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get heading2 => GoogleFonts.cairo(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get productTitle => GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get priceText => GoogleFonts.cairo(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF9775FA),
      );

  static TextStyle get bodyText => GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        height: 1.5,
      );

  static TextStyle get subtitleGrey => GoogleFonts.cairo(
        fontSize: 12,
        color: Colors.grey,
      );

  static TextStyle get buttonText => GoogleFonts.cairo(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      );
}
