import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AppButtonTheme {
  AppButtonTheme._();

  static ElevatedButtonThemeData get elevatedButton => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.textOnPrimary,
      disabledBackgroundColor: AppColors.lightBorder,
      elevation: 0,
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: AppSpacing.brMd),
      textStyle:
      const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    ),
  );

  static OutlinedButtonThemeData get outlinedButton => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: const BorderSide(color: AppColors.primary, width: 1.4),
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: 15),
      shape: RoundedRectangleBorder(borderRadius: AppSpacing.brMd),
      textStyle:
      const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    ),
  );

  static TextButtonThemeData get textButton => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      textStyle:
      const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
  );
}
