import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';

import 'checkout_section_title.dart';

class CheckoutReviewItems extends StatelessWidget {
  final CartController cartController;

  const CheckoutReviewItems({super.key, required this.cartController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CheckoutSectionTitle("Review Items"),
        const SizedBox(height: 15),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cartController.cartItems.length,
            itemBuilder: (context, index) {
              final item = cartController.cartItems[index];
              return Container(
                width: 70,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _checkoutImage(item.image),
                      Align(
                        alignment: Alignment.topRight,
                        child: CircleAvatar(
                          radius: 11,
                          backgroundColor: Colors.teal,
                          child: Text(
                            "${item.quantity}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _checkoutImage(String image) {
    if (image.isEmpty) {
      return const ColoredBox(
        color: Color(0xFFF5F5F5),
        child: Icon(Icons.image_not_supported, color: Colors.grey),
      );
    }

    final isNetwork =
        image.startsWith('http://') || image.startsWith('https://');
    if (isNetwork) {
      return Image.network(
        image,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) =>
            const Icon(Icons.broken_image, color: Colors.grey),
      );
    }

    return Image.asset(
      image,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) =>
          const Icon(Icons.broken_image, color: Colors.grey),
    );
  }
}
