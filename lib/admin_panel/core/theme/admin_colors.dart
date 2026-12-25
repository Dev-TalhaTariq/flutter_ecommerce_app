import 'package:flutter/material.dart';







class AdminColors {
  AdminColors._();


  static const Color accent = Color(0xFF2D6A6A);
  static const Color accentHover = Color(0xFF245757);
  static const Color accentSoft = Color(0xFFE8F0F0);


  static const Color background = Color(0xFFF6F7F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF1F3F5);
  static const Color border = Color(0xFFE3E6E9);
  static const Color borderStrong = Color(0xFFCBD1D6);


  static const Color textPrimary = Color(0xFF1F2A2E);
  static const Color textSecondary = Color(0xFF65737B);
  static const Color textMuted = Color(0xFF98A4AB);
  static const Color textOnAccent = Color(0xFFFFFFFF);


  static const Color success = Color(0xFF1E8E5A);
  static const Color successSoft = Color(0xFFE4F4EC);
  static const Color warning = Color(0xFFC77A0A);
  static const Color warningSoft = Color(0xFFFBF0DD);
  static const Color danger = Color(0xFFCE3A3F);
  static const Color dangerSoft = Color(0xFFFAE6E7);


  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: const Color(0xFF1F2A2E).withValues(alpha: 0.05),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get hoverShadow => [
    BoxShadow(
      color: const Color(0xFF1F2A2E).withValues(alpha: 0.10),
      blurRadius: 20,
      offset: const Offset(0, 6),
    ),
  ];
}