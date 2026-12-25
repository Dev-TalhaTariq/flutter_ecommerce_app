import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {
  AppTextTheme._();

  static TextTheme light(Color primary, Color secondary) {
    final t = GoogleFonts.plusJakartaSansTextTheme();
    return t.apply(bodyColor: primary, displayColor: primary).copyWith(
      displayLarge: t.displayLarge?.copyWith(
          fontSize: 34, fontWeight: FontWeight.w800, color: primary),
      headlineMedium: t.headlineMedium?.copyWith(
          fontSize: 24, fontWeight: FontWeight.w700, color: primary),
      titleLarge: t.titleLarge?.copyWith(
          fontSize: 18, fontWeight: FontWeight.w700, color: primary),
      titleMedium: t.titleMedium?.copyWith(
          fontSize: 15, fontWeight: FontWeight.w600, color: primary),
      bodyLarge: t.bodyLarge
          ?.copyWith(fontSize: 15, height: 1.45, color: primary),
      bodyMedium: t.bodyMedium
          ?.copyWith(fontSize: 13.5, height: 1.45, color: secondary),
      bodySmall: t.bodySmall?.copyWith(fontSize: 12, color: secondary),
      labelLarge: t.labelLarge?.copyWith(
          fontSize: 14, fontWeight: FontWeight.w600, color: primary),
      labelSmall: t.labelSmall?.copyWith(
          fontSize: 11, fontWeight: FontWeight.w500, color: secondary),
    );
  }
}
