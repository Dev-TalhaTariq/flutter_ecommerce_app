import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  //BRAND
  static const Color primary = Color(0xFF00A9A9);
  static const Color primaryDark = Color(0xFF007A7A);
  static const Color primaryLight = Color(0xFF4FD1D1);
  static const Color primarySoft = Color(0xFFE0F7F7);
  static const Color accent = Color(0xFFFF6B5C);
  static const Color accentSoft = Color(0xFFFFE8E5);

  //LIGHT
  static const Color lightBg = Color(0xFFF7FAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFF0F5F5);
  static const Color lightBorder = Color(0xFFE5ECEC);
  static const Color lightTextPrimary = Color(0xFF15201F);
  static const Color lightTextSecondary = Color(0xFF61706F);
  static const Color lightTextMuted = Color(0xFF9AA8A7);

  //STATUS
  static const Color success = Color(0xFF1FA971);
  static const Color successSoft = Color(0xFFE3F6EE);
  static const Color warning = Color(0xFFE8A317);
  static const Color warningSoft = Color(0xFFFDF3DE);
  static const Color danger = Color(0xFFE5484D);
  static const Color dangerSoft = Color(0xFFFBE7E8);

  static const Color textOnPrimary = Color(0xFFFFFFFF);

  //SHADOWS
  static List<BoxShadow> cardShadow([bool _ = false]) => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  //OLD NAMES
  static Color bg(BuildContext _) => lightBg;
  static Color surface(BuildContext _) => lightSurface;
  static Color surfaceAlt(BuildContext _) => lightSurfaceAlt;
  static Color border(BuildContext _) => lightBorder;
  static Color textPrimary(BuildContext _) => lightTextPrimary;
  static Color textSecondary(BuildContext _) => lightTextSecondary;
  static Color textMuted(BuildContext _) => lightTextMuted;
  static List<BoxShadow> shadow(BuildContext _) => cardShadow();

  static const Color darkBg = lightBg;
  static const Color darkSurface = lightSurface;
  static const Color darkSurfaceAlt = lightSurfaceAlt;
  static const Color darkBorder = lightBorder;
  static const Color darkTextPrimary = lightTextPrimary;
  static const Color darkTextSecondary = lightTextSecondary;
  static const Color darkTextMuted = lightTextMuted;
}
