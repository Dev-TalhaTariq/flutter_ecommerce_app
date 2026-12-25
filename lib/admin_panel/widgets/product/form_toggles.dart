import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/product/product_form_controller.dart';

class ProductFormToggles extends StatelessWidget {
  const ProductFormToggles({super.key, required this.controller});

  final ProductFormController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Row(
        children: [
          _toggle(
            'Featured Product',
            Iconsax.star1,
            controller.isFeatured.value,
                () => controller.isFeatured.value = !controller.isFeatured.value,
          ),
          if (!controller.isBundleForm) ...[
            const SizedBox(width: AppSpacing.md),
            _toggle(
              'Bundle Pack',
              Iconsax.layer,
              controller.isBundle.value,
                  () => controller.isBundle.value = !controller.isBundle.value,
            ),
          ],
        ],
      ),
    );
  }

  Widget _toggle(
      String label,
      IconData icon,
      bool selected,
      VoidCallback onTap,
      ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brMd,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected ? AdminColors.accentSoft : AdminColors.surface,
            borderRadius: AppSpacing.brMd,
            border: Border.all(
              color: selected ? AdminColors.accent : AdminColors.border,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? AdminColors.accent : AdminColors.textMuted,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                  color: selected
                      ? AdminColors.accent
                      : AdminColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
