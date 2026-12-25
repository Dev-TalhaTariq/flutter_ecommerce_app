import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/screens/product_details.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_card.dart';
import 'package:new_ecommerce_app/customer_app/features/store/controllers/store_controller.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class StoreProductGrid extends StatelessWidget {
  final StoreController controller;

  const StoreProductGrid({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(
          () => Text(
            controller.isLoading.value
                ? "Loading products..."
                : "${controller.allProducts.length} Product${controller.allProducts.length == 1 ? '' : 's'}",
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Obx(() {
          if (controller.isLoading.value) {
            return const Padding(
              padding: EdgeInsets.only(top: 80),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          if (controller.allProducts.isEmpty) {
            return Padding(
              padding: const EdgeInsets.only(top: 80),
              child: Center(
                child: Column(
                  children: [
                    const Icon(Iconsax.box, size: 48, color: Colors.grey),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      controller.searchQuery.value.isEmpty
                          ? "No products available"
                          : "No matching products",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            );
          }
          return LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 700 ? 3 : 2;
              final cardWidth =
                  (constraints.maxWidth - (columns - 1) * 12) / columns;
              final cardHeight = cardWidth < 150 ? 280.0 : 310.0;
              return GridView.builder(
                itemCount: controller.allProducts.length,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: cardHeight,
                ),
                itemBuilder: (_, index) {
                  final product = controller.allProducts[index];
                  return ProductCard(
                    item: product,
                    onTap: () => Get.to(() => ProductDetails(product: product)),
                  );
                },
              );
            },
          );
        }),
      ],
    );
  }
}
