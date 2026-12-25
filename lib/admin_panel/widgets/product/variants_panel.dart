import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/product/product_form_controller.dart';
import './variant_card.dart';
import '../shared/app_button.dart';

class ProductVariantsPanel extends StatelessWidget {
  const ProductVariantsPanel({super.key, required this.controller});

  final ProductFormController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AdminColors.surface,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            color: AdminColors.surfaceAlt,
            child: const Row(
              children: [
                Icon(Iconsax.box, color: AdminColors.accent),
                SizedBox(width: AppSpacing.sm),
                Text(
                  'VARIANTS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AdminColors.textPrimary,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.productSizes.isEmpty) {
                return const Center(
                  child: Text(
                    'No variants added yet',
                    style: TextStyle(color: AdminColors.textSecondary),
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: controller.productSizes.length,
                itemBuilder: (context, index) => Obx(
                  () => VariantCard(
                    index: index,
                    totalCount: controller.productSizes.length,
                    sizeOptions: controller.availableSizes.toList(
                      growable: false,
                    ),
                    selectedSize: controller.productSizes[index],
                    onSizeChanged: (value) {
                      controller.productSizes[index] =
                          value ?? controller.productSizes[index];
                      controller.productSizes.refresh();
                      controller.onFormChanged();
                    },
                    imageBytes: controller.variantImageBytes[index],
                    imageUrl: controller.variantImageUrls[index],
                    onPickImage: () => controller.pickVariantImage(index),
                    priceCtrl: controller.priceCtrls[index],
                    oldPriceCtrl: controller.oldPriceCtrls[index],
                    qtyCtrl: controller.qtyCtrls[index],
                    oldPriceEnabled: controller.isOldPriceEnabled[index],
                    onToggleOldPrice: (value) =>
                        controller.toggleOldPrice(index, value),
                    onMoveUp: () => controller.moveUp(index),
                    onMoveDown: () => controller.moveDown(index),
                    onRemove: () => controller.removeSizeVariant(index),
                    onFormChanged: controller.onFormChanged,
                  ),
                ),
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: SizedBox(
              width: double.infinity,
              child: AppButton.primary(
                label: 'Add Variant',
                icon: Iconsax.add,
                onPressed: controller.addNewSize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
