import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AppNavigationTheme {
  AppNavigationTheme._();

  static AppBarTheme get appBar => AppBarTheme(
    backgroundColor: AppColors.lightSurface,
    foregroundColor: AppColors.lightTextPrimary,
    elevation: 0,
    scrolledUnderElevation: 0.5,
    centerTitle: false,
    titleTextStyle: TextStyle(
        color: AppColors.lightTextPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w700),
    iconTheme: IconThemeData(color: AppColors.lightTextPrimary),
  );

  static SnackBarThemeData get snackBar => SnackBarThemeData(
    backgroundColor: AppColors.lightTextPrimary,
    contentTextStyle: const TextStyle(color: Colors.white, fontSize: 13.5),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: AppSpacing.brMd),
  );

  static BottomNavigationBarThemeData get bottomNavigationBar => BottomNavigationBarThemeData(
    backgroundColor: AppColors.lightSurface,
    selectedItemColor: AppColors.primary,
    unselectedItemColor: AppColors.lightTextMuted,
    selectedLabelStyle:
    const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
    unselectedLabelStyle: const TextStyle(fontSize: 11),
    type: BottomNavigationBarType.fixed,
    elevation: 8,
  );
}
