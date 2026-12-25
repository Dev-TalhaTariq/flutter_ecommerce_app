import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/presentation/widgets/cart_checkout_section.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/presentation/widgets/cart_item_tile.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/presentation/widgets/cart_promo_code_section.dart';

import '../../../../../shared/constants/app_colors.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.put(CartController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Cart",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Iconsax.shopping_cart,
                  size: 80,
                  color: Colors.grey.shade300,
                ),
                const SizedBox(height: 10),
                const Text(
                  "Your cart is empty!",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                padding: const EdgeInsets.all(16),
                itemCount: cartController.cartItems.length,
                itemBuilder: (context, index) => CartItemTile(
                  item: cartController.cartItems[index],
                  index: index,
                  controller: cartController,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: CartPromoCodeSection(primary: AppColors.primary),
            ),
            CartCheckoutSection(
              controller: cartController,
              primary: AppColors.primary,
            ),
          ],
        );
      }),
    );
  }
}
