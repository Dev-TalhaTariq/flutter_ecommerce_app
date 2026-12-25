import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/customer_app/features/wishlist/controllers/favorite_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';

class FavouriteIcon extends StatelessWidget {
  final ProductModel item;
  final double size;

  const FavouriteIcon({super.key, required this.item, this.size = 22});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<FavouriteController>()) {
      Get.put(FavouriteController(), permanent: true);
    }
    final controller = Get.find<FavouriteController>();

    return Obx(() {
      final isFav = controller.isFavourite(item.id);

      return GestureDetector(
        onTap: () => controller.toggleFavourite(item),
        behavior: HitTestBehavior.opaque,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, anim) =>
              ScaleTransition(scale: anim, child: child),
          child: Container(
            key: ValueKey(isFav),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.surface(context).withValues(alpha: 0.9),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isFav ? Iconsax.heart5 : Iconsax.heart,
              size: size,
              color: isFav ? AppColors.danger : AppColors.textMuted(context),
            ),
          ),
        ),
      );
    });
  }
}