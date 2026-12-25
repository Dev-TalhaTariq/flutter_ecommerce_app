import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AppInputTheme {
  AppInputTheme._();

  static InputDecorationTheme get inputDecoration => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.lightSurfaceAlt,
    hintStyle: TextStyle(color: AppColors.lightTextMuted, fontSize: 14),
    labelStyle: TextStyle(color: AppColors.lightTextSecondary, fontSize: 14),
    contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md, vertical: 16),
    border: OutlineInputBorder(
        borderRadius: AppSpacing.brMd,
        borderSide: BorderSide(color: AppColors.lightBorder)),
    enabledBorder: OutlineInputBorder(
        borderRadius: AppSpacing.brMd,
        borderSide: BorderSide(color: AppColors.lightBorder)),
    focusedBorder: OutlineInputBorder(
        borderRadius: AppSpacing.brMd,
        borderSide:
        const BorderSide(color: AppColors.primary, width: 1.6)),
    errorBorder: OutlineInputBorder(
        borderRadius: AppSpacing.brMd,
        borderSide: const BorderSide(color: AppColors.danger)),
  );
}
