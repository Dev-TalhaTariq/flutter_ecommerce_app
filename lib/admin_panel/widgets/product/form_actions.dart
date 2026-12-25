import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/product/add_product_controller.dart';
import '../../controller/product/edit_product_controller.dart';
import '../../controller/product/product_form_controller.dart';
import '../shared/app_button.dart';

class FormActions extends StatelessWidget {
  const FormActions({super.key, required this.controller, required this.isEdit});

  final ProductFormController controller;
  final bool isEdit;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      controller.formTick.value;
      final loading = controller.isLoading.value;

      if (isEdit) {
        final edit = controller as EditProductController;
        if (!edit.isProductLoaded.value) return const SizedBox.shrink();
        if (edit.isDraft.value) {
          return Row(
            children: [
              TextButton(
                onPressed: loading ? null : () => edit.updateProduct(),
                child: const Text('SAVE DRAFT'),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.sm,
                  right: AppSpacing.md,
                ),
                child: AppButton.primary(
                  label: 'Publish',
                  icon: Iconsax.send_2,
                  isLoading: loading,
                  onPressed: loading
                      ? null
                      : () => edit.updateProduct(publish: true),
                ),
              ),
            ],
          );
        }
        return Padding(
          padding: const EdgeInsets.only(right: AppSpacing.md),
          child: AppButton.primary(
            label: 'Update',
            icon: Iconsax.tick_circle,
            isLoading: loading,
            onPressed: loading ? null : () => edit.updateProduct(),
          ),
        );
      }

      final add = controller as AddProductController;
      final ready = controller.isPublishReady;
      final missing = controller.missingFields;

      return Row(
        children: [
          if (!ready)
            Tooltip(
              message: 'Missing: ${missing.join(', ')}',
              child: const Padding(
                padding: EdgeInsets.only(right: AppSpacing.sm),
                child: Icon(
                  Iconsax.info_circle,
                  size: 18,
                  color: AdminColors.warning,
                ),
              ),
            ),
          TextButton(
            onPressed: loading ? null : () => add.saveProduct(isDraft: true),
            child: const Text(
              'DRAFT',
              style: TextStyle(
                color: AdminColors.textSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: AppButton.primary(
              label: 'Publish',
              icon: Iconsax.send_2,
              isLoading: loading,
              onPressed: loading ? null : () => add.saveProduct(isDraft: false),
            ),
          ),
        ],
      );
    });
  }
}
