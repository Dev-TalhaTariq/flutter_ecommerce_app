import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/customer_app/core/theme/text_theme.dart';
import './button_theme.dart';
import './input_theme.dart';
import './navigation_theme.dart';
import './selection_theme.dart';
import './surface_theme.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.light);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.lightBg,
      primaryColor: AppColors.primary,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.lightSurface,
        error: AppColors.danger,
      ),
      textTheme: AppTextTheme.light(
        AppColors.lightTextPrimary,
        AppColors.lightTextSecondary,
      ),
      appBarTheme: AppNavigationTheme.appBar,
      bottomNavigationBarTheme: AppNavigationTheme.bottomNavigationBar,
      snackBarTheme: AppNavigationTheme.snackBar,
      inputDecorationTheme: AppInputTheme.inputDecoration,
      elevatedButtonTheme: AppButtonTheme.elevatedButton,
      outlinedButtonTheme: AppButtonTheme.outlinedButton,
      textButtonTheme: AppButtonTheme.textButton,
      cardTheme: AppSurfaceTheme.card,
      dialogTheme: AppSurfaceTheme.dialog,
      dividerTheme: AppSurfaceTheme.divider,
      chipTheme: AppSelectionTheme.chip,
      switchTheme: AppSelectionTheme.switches,
      checkboxTheme: AppSelectionTheme.checkbox,
    );
  }
  static ThemeData get dark => light;
}
