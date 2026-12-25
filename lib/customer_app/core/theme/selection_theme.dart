import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AppSelectionTheme {
  AppSelectionTheme._();

  static ChipThemeData get chip => ChipThemeData(
    backgroundColor: AppColors.lightSurfaceAlt,
    selectedColor: AppColors.primarySoft,
    labelStyle: TextStyle(color: AppColors.lightTextPrimary, fontSize: 12.5),
    side: BorderSide(color: AppColors.lightBorder),
    shape: RoundedRectangleBorder(borderRadius: AppSpacing.brPill),
  );

  static SwitchThemeData get switches => SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith((s) =>
    s.contains(WidgetState.selected)
        ? AppColors.primary
        : Colors.grey),
    trackColor: WidgetStateProperty.resolveWith((s) =>
    s.contains(WidgetState.selected)
        ? AppColors.primarySoft
        : AppColors.lightSurfaceAlt),
  );

  static CheckboxThemeData get checkbox => CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith((s) =>
    s.contains(WidgetState.selected)
        ? AppColors.primary
        : Colors.transparent),
    side: BorderSide(color: AppColors.lightBorder, width: 1.5),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
  );
}
