import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  // Spacing scale
  static const double xs = 6;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  // Radii
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusPill = 999;

  // Layout
  static const double sidebarWidth = 240;
  static const double drawerWidth = 460;
  static const double maxContentWidth = 1200;

  // Ready-made radius objects
  static const BorderRadius brSm = BorderRadius.all(Radius.circular(radiusSm));
  static const BorderRadius brMd = BorderRadius.all(Radius.circular(radiusMd));
  static const BorderRadius brLg = BorderRadius.all(Radius.circular(radiusLg));
  static const BorderRadius brPill =
  BorderRadius.all(Radius.circular(radiusPill));
}