import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_card.dart';
import 'package:new_ecommerce_app/customer_app/features/wishlist/controllers/favorite_controller.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../../product/presentation/screens/product_details.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<FavouriteController>()) {
      Get.put(FavouriteController(), permanent: true);
    }
    final controller = Get.find<FavouriteController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wishlist"),
        actions: [
          Obx(() {
            if (controller.favouriteItems.isEmpty) return const SizedBox();
            return IconButton(
              icon: const Icon(Iconsax.trash, color: AppColors.danger),
              tooltip: "Clear all",
              onPressed: () => _confirmClear(context, controller),
            );
          }),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value &&
            controller.favouriteItems.isEmpty) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primary));
        }
        if (controller.favouriteItems.isEmpty) return _empty(context);

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: controller.loadFavourites,
          child: GridView.builder(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: controller.favouriteItems.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 310,
              crossAxisSpacing: AppSpacing.md,
              mainAxisSpacing: AppSpacing.md,
            ),
            itemBuilder: (context, index) {
              final item = controller.favouriteItems[index];
              return ProductCard(
                item: item,
                onTap: () => Get.to(() => ProductDetails(product: item)),
              );
            },
          ),
        );
      }),
    );
  }

  Widget _empty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Iconsax.heart_slash,
              size: 80, color: AppColors.textMuted(context)),
          const SizedBox(height: AppSpacing.md),
          Text("Your wishlist is empty",
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text("Tap the heart on any product to save it here.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted(context))),
        ],
      ),
    );
  }

  void _confirmClear(BuildContext context, FavouriteController c) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Clear Wishlist?"),
        content: const Text(
            "This will remove all saved products and bundles."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              c.clearAll();
            },
            child: const Text("Clear All",
                style: TextStyle(
                    color: AppColors.danger, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}