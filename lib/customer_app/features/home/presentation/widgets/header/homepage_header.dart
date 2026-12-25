import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/wishlist/controllers/favorite_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/controllers/user_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/presentation/screens/cartpage.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/widgets/header/appbar_categories.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/widgets/header/curved_edges.dart';
import 'package:new_ecommerce_app/customer_app/features/wishlist/presentation/screens/wishlist_sreen.dart';

import '../../../../../../shared/constants/app_colors.dart';

import 'package:get/get.dart';

class HomePageHeader extends StatelessWidget {
  const HomePageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final userData = Get.find<UserController>();
    final cartData = Get.find<CartController>();
    if (!Get.isRegistered<FavouriteController>()) {
      Get.put(FavouriteController(), permanent: true);
    }
    final favouriteData = Get.find<FavouriteController>();
    const onPrimary = AppColors.textOnPrimary;

    return ClipPath(
      clipper: HomepageCurve(),
      child: Container(
        height: 320,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Your health, Our priority",
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(
                                    color: onPrimary.withValues(alpha: 0.75),
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Obx(() {
                              final name = userData.user.value.fullName.trim();
                              return Text(
                                name.isEmpty ? "Welcome!" : "Welcome $name!",
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(color: onPrimary),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              );
                            }),
                          ],
                        ),
                      ),
                      Obx(
                        () => _iconWithBadge(
                          context,
                          icon: Iconsax.heart,
                          count: favouriteData.favouriteItems.length,
                          badgeColor: AppColors.accent,
                          onTap: () => Get.to(() => WishlistScreen()),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Obx(
                        () => _iconWithBadge(
                          context,
                          icon: Icons.shopping_bag_outlined,
                          count: cartData.itemCount,
                          badgeColor: AppColors.lightTextPrimary,
                          onTap: () => Get.to(() => const CartScreen()),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.lightSurface,
                      hintText: "Search for products",
                      hintStyle: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: AppColors.lightTextMuted),
                      prefixIcon: const Icon(
                        Iconsax.search_normal,
                        color: AppColors.lightTextMuted,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 17),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Popular Categories",
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(color: onPrimary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.only(left: 15),
              child: AppBarCategories(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconWithBadge(
    BuildContext context, {
    required IconData icon,
    required int count,
    required Color badgeColor,
    required VoidCallback onTap,
  }) {
    return Stack(
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(icon, color: AppColors.textOnPrimary, size: 28),
        ),
        if (count > 0)
          Positioned(
            right: 2,
            top: 2,
            child: Container(
              padding: const EdgeInsets.all(4),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              decoration: BoxDecoration(
                color: badgeColor,
                shape: BoxShape.circle,
              ),
              child: Text(
                "$count",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
