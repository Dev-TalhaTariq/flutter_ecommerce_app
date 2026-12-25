import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AppSurfaceTheme {
  AppSurfaceTheme._();

  static CardThemeData get card => CardThemeData(
    color: AppColors.lightSurface,
    elevation: 0,
    shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.brLg,
        side: BorderSide(color: AppColors.lightBorder)),
    margin: EdgeInsets.zero,
  );

  static DialogThemeData get dialog => DialogThemeData(
    backgroundColor: AppColors.lightSurface,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: AppSpacing.brLg),
    titleTextStyle: TextStyle(
        color: AppColors.lightTextPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w700),
    contentTextStyle: TextStyle(color: AppColors.lightTextSecondary, fontSize: 14),
  );

  static DividerThemeData get divider =>
      const DividerThemeData(color: AppColors.lightBorder, thickness: 1);
}
