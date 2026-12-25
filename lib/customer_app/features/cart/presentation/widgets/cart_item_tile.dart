import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/models/cart_item_model.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';

class CartItemTile extends StatelessWidget {
  final CartItemModel item;
  final int index;
  final CartController controller;

  const CartItemTile({
    super.key,
    required this.item,
    required this.index,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final savings = item.discount?.replaceAll('-', '').trim();
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: _cartImage(item.image),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.isBundle == true &&
                    savings != null &&
                    savings.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    margin: const EdgeInsets.only(bottom: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "BUNDLE SAVINGS $savings",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (!item.isBundle && item.size.isNotEmpty)
                  Text(
                    "Size: ${item.size}",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                const SizedBox(height: 8),
                Text(
                  "Rs. ${item.price}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () => controller.removeItem(index),
                icon: const Icon(Iconsax.trash, color: Colors.red, size: 20),
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => controller.updateQuantity(index, false),
                    child: _quantityButton(
                      Icons.remove,
                      Colors.grey.shade300,
                      Colors.black,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "${item.quantity}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => controller.updateQuantity(index, true),
                    child: _quantityButton(
                      Icons.add,
                      AppColors.primary,
                      Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cartImage(String image) {
    if (image.isEmpty) {
      return const Icon(Icons.medication_liquid, color: Colors.grey);
    }

    final isNetwork =
        image.startsWith('http://') || image.startsWith('https://');
    final imageWidget = isNetwork
        ? Image.network(
            image,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.medication_liquid, color: Colors.grey),
          )
        : Image.asset(
            image,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.medication_liquid, color: Colors.grey),
          );
    return imageWidget;
  }

  Widget _quantityButton(IconData icon, Color background, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 16, color: iconColor),
    );
  }
}
