import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/presentation/screens/cartpage.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class StoreCartAction extends StatelessWidget {
  const StoreCartAction({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.lg),
      child: Obx(() {
        final cart = Get.isRegistered<CartController>()
            ? Get.find<CartController>()
            : Get.put(CartController());
        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () => Get.to(() => const CartScreen()),
              icon: const Icon(
                Icons.shopping_bag_outlined,
                color: Colors.black,
                size: 27,
              ),
            ),
            if (cart.itemCount > 0)
              Positioned(
                right: 2,
                top: 2,
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "${cart.itemCount}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}
