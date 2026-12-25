import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';
import '../widgets/snackbar_content.dart';

class AppSnackbar {
  AppSnackbar._();

  static void success(String message, {String? title}) => _show(
    title: title ?? "Success",
    message: message,
    icon: Iconsax.tick_circle,
    color: AppColors.success,
  );

  static void error(String message, {String? title}) => _show(
    title: title ?? "Error",
    message: message,
    icon: Iconsax.close_circle,
    color: AppColors.danger,
  );

  static void warning(String message, {String? title}) => _show(
    title: title ?? "Notice",
    message: message,
    icon: Iconsax.info_circle,
    color: AppColors.warning,
  );

  static void info(String message, {String? title}) => _show(
    title: title ?? "Info",
    message: message,
    icon: Iconsax.message_question,
    color: AppColors.primary,
  );

  static void _show({
    required String title,
    required String message,
    required IconData icon,
    required Color color,
  }) {
    if (Get.isSnackbarOpen) Get.closeAllSnackbars();

    Get.rawSnackbar(
      messageText: SnackbarContent(
        title: title,
        message: message,
        icon: icon,
        color: color,
      ),
      backgroundColor: AppColors.lightSurface,
      borderColor: color.withValues(alpha: 0.3),
      borderWidth: 1,
      borderRadius: AppSpacing.radiusMd,
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 350),
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
      boxShadows: AppColors.cardShadow(),
      dismissDirection: DismissDirection.horizontal,
    );
  }
}
