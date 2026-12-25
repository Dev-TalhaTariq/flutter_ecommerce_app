import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/bundle_product_card.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_card.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../../product/controllers/product_filter_controller.dart';
import '../../../product/presentation/screens/product_details.dart';

class CategoryProductsScreen extends StatelessWidget {
  final FilterMode mode;
  final String categoryName;
  final String title;

  const CategoryProductsScreen({
    super.key,
    required this.mode,
    required this.categoryName,
    required this.title,
  });

  factory CategoryProductsScreen.forCategory(String category) {
    return CategoryProductsScreen(
      mode: FilterMode.category,
      categoryName: category,
      title: category,
    );
  }

  factory CategoryProductsScreen.forConcern({
    required String concernName,
    required String categoryName,
  }) {
    return CategoryProductsScreen(
      mode: FilterMode.healthConcern,
      categoryName: categoryName,
      title: concernName,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tag = "${mode.name}_$categoryName";
    final controller = Get.put(
      ProductFilterController(
          mode: mode, categoryName: categoryName, displayTitle: title),
      tag: tag,
    );

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primary));
        }
        if (controller.error.value != null) {
          return _Message(
            icon: Iconsax.warning_2,
            text: controller.error.value!,
            actionLabel: "Retry",
            onAction: controller.fetch,
          );
        }
        if (controller.isEmpty) {
          return const _Message(
            icon: Iconsax.box,
            text: "No products found for this selection yet.",
          );
        }

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: controller.fetch,
          child: CustomScrollView(
            slivers: [
              if (controller.bundles.isNotEmpty) ...[
                _header(context, "Bundles"),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 375,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg),
                      physics: const BouncingScrollPhysics(),
                      itemCount: controller.bundles.length,
                      itemBuilder: (_, i) {
                        final b = controller.bundles[i];
                        return Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.md),
                          child: BundleProductCard(
                            item: b,
                            onTap: () =>
                                Get.to(() => ProductDetails(product: b)),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
              if (controller.products.isNotEmpty) ...[
                _header(context, "Products"),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.lg + MediaQuery.of(context).viewPadding.bottom,
                    ),
                    sliver: SliverGrid(
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: AppSpacing.md,
                        mainAxisSpacing: AppSpacing.md,
                        mainAxisExtent: 310,
                      ),
                      delegate: SliverChildBuilderDelegate(
                            (_, i) {
                          final p = controller.products[i];
                          return ProductCard(
                            item: p,
                            onTap: () =>
                                Get.to(() => ProductDetails(product: p)),
                          );
                        },
                        childCount: controller.products.length,

                      ),
                    ),
                  ),
              ],
            ],
          ),
        );
      }),
    );
  }

  Widget _header(BuildContext context, String label) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.md),
        child: Text(label, style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final IconData icon;
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _Message({
    required this.icon,
    required this.text,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 56, color: AppColors.textMuted(context)),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: Text(text,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMuted(context))),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: AppSpacing.md),
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}