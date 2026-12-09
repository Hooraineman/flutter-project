import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colors taken from the approved HTML design.
class AppColors {
  static const rose = Color(0xFFA4545E);
  static const roseLight = Color(0xFFF7E3DB);
  static const ivory = Color(0xFFFDF2EE);
  static const card = Colors.white;
  static const ink = Color(0xFF3A2427);
  static const muted = Color(0xFF8A6F70);
  static const dash = Color(0xFFE7CFC6);
}

/// Fraunces for headings (design font).
TextStyle heading(double size, {Color color = AppColors.ink}) =>
    GoogleFonts.fraunces(
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.2,
    );

/// DM Sans for body text (design font).
TextStyle body(
  double size, {
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.ink,
}) =>
    GoogleFonts.dmSans(fontSize: size, fontWeight: weight, color: color);

const List<BoxShadow> softShadow = [
  BoxShadow(color: Color(0x1AA4545E), blurRadius: 18, offset: Offset(0, 6)),
];

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.rose,
      surface: AppColors.ivory,
    ),
    scaffoldBackgroundColor: AppColors.ivory,
    textTheme: GoogleFonts.dmSansTextTheme(),
  );
}
