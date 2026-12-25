import 'package:flutter/material.dart';

import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';

class FormSection extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Widget child;
  final EdgeInsets padding;

  const FormSection({
    super.key,
    required this.title,
    this.icon,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AdminColors.surface,
        borderRadius: AppSpacing.brMd,
        border: Border.all(color: AdminColors.border),
        boxShadow: AdminColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: AdminColors.accent),
                const SizedBox(width: AppSpacing.xs),
              ],
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: AdminColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}
