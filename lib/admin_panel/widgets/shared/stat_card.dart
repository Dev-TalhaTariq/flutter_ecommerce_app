import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';



class StatCard extends StatelessWidget {
  final String label;
  final num value;
  final IconData icon;
  final Color? accent;
  final String prefix;
  final String suffix;
  final bool isDecimal;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.accent,
    this.prefix = "",
    this.suffix = "",
    this.isDecimal = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = accent ?? AdminColors.accent;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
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
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: AppSpacing.brSm,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value.toDouble()),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) {
              final shown = isDecimal
                  ? v.toStringAsFixed(1)
                  : v.round().toString();
              return Text(
                "$prefix$shown$suffix",
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AdminColors.textPrimary),
              );
            },
          ),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 12.5, color: AdminColors.textSecondary)),
        ],
      ),
    );
  }
}