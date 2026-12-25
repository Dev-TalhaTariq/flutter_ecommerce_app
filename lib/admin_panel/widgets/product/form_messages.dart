import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';

class ProductLoadError extends StatelessWidget {
  const ProductLoadError({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: const TextStyle(color: AdminColors.danger)),
          const SizedBox(height: AppSpacing.md),
          TextButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}

class DropdownErrorBanner extends StatelessWidget {
  const DropdownErrorBanner({
    super.key,
    required this.message,
    required this.onRetry,
    required this.isLoading,
  });

  final String message;
  final VoidCallback onRetry;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AdminColors.warningSoft,
        borderRadius: AppSpacing.brMd,
        border: Border.all(color: AdminColors.warning),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: AdminColors.textPrimary),
            ),
          ),
          TextButton(
            onPressed: isLoading ? null : onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
