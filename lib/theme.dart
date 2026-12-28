import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const brown = Color(0xFF4A2E21);
const orange = Color(0xFFC4622D);
const cream = Color(0xFFFFF9EF);
const oat = Color(0xFFFADDBF);
const peach = Color(0xFFF2C49A);

const softShadow = [
  BoxShadow(color: Color(0x26804020), blurRadius: 18, offset: Offset(0, 8))
];

TextStyle heading(double size, [Color color = brown]) => GoogleFonts.lora(
    fontSize: size, fontWeight: FontWeight.w600, height: 1.2, color: color);

ThemeData appTheme() {
  final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: orange).copyWith(
          primary: brown,
          onPrimary: cream,
          surface: oat,
          secondaryContainer: peach,
          onSecondaryContainer: brown,
          outline: peach));
  return base.copyWith(
    scaffoldBackgroundColor: oat,
    textTheme: GoogleFonts.manropeTextTheme(base.textTheme)
        .apply(bodyColor: brown, displayColor: brown),
  );
}