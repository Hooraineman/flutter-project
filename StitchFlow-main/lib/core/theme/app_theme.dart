import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class C {
  static const sd = Color(0xFF6B1F2B), sl = Color(0xFFF7E3DB), iv = Color(0xFFFDF2EE);
  static const ink = Color(0xFF3A2427), mt = Color(0xFF8A6F70), ok = Color(0xFF2F5B3A);
}

TextStyle serif(double s, {Color c = C.ink}) =>
    GoogleFonts.fraunces(fontSize: s, fontWeight: FontWeight.w600, color: c, height: 1.2);
TextStyle sans(double s, {Color c = C.ink, FontWeight w = FontWeight.w400}) =>
    GoogleFonts.dmSans(fontSize: s, fontWeight: w, color: c);
Widget gap(double h) => SizedBox(height: h);

