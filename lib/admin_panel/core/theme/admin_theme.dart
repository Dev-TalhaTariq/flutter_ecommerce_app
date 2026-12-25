import 'package:flutter/material.dart';

import '../../../shared/constants/app_spacing.dart';
import './admin_colors.dart';

class AdminTheme {
  AdminTheme._();

  static ThemeData get theme {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AdminColors.background,
      colorScheme: base.colorScheme.copyWith(
        primary: AdminColors.accent,
        surface: AdminColors.surface,
      ),
      textTheme: base.textTheme,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AdminColors.accent,
        selectionColor: AdminColors.accent.withValues(alpha: 0.22),
        selectionHandleColor: AdminColors.accent,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AdminColors.accent),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AdminColors.surface,
        hintStyle: const TextStyle(color: AdminColors.textMuted, fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.brMd,
          borderSide: const BorderSide(color: AdminColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.brMd,
          borderSide: const BorderSide(color: AdminColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.brMd,
          borderSide: const BorderSide(color: AdminColors.accent, width: 1.5),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AdminColors.accent
              : Colors.transparent,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        side: const BorderSide(color: AdminColors.borderStrong, width: 1.5),
      ),
      dividerTheme: const DividerThemeData(
        color: AdminColors.border,
        thickness: 1,
      ),
    );
  }
}
