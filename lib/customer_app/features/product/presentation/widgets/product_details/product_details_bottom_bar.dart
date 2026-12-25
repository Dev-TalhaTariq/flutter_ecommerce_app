import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class ProductDetailsBottomBar extends StatelessWidget {
  final VoidCallback onAddToCart;

  const ProductDetailsBottomBar({super.key, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(color: AppColors.surface(context)),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceAlt(context),
                borderRadius: AppSpacing.brMd,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: cart.decrementTempQty,
                    icon: const Icon(Iconsax.minus_cirlce, size: 22),
                    color: AppColors.textSecondary(context),
                  ),
                  Obx(
                    () => Text(
                      "${cart.tempQty.value}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: cart.incrementTempQty,
                    icon: const Icon(Iconsax.add_circle, size: 22),
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onAddToCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.textOnPrimary,
                  minimumSize: const Size(0, 54),
                  shape: RoundedRectangleBorder(borderRadius: AppSpacing.brMd),
                ),
                icon: const Icon(Iconsax.shopping_bag, size: 20),
                label: const Text(
                  "ADD TO CART",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
