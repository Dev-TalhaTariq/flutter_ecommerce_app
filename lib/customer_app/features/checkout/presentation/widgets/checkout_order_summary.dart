import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';

import 'checkout_section_title.dart';

class CheckoutOrderSummary extends StatelessWidget {
  final CartController cartController;

  const CheckoutOrderSummary({super.key, required this.cartController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CheckoutSectionTitle("Order Summary"),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              _summaryRow("Subtotal", "Rs. ${cartController.subtotal}"),
              const SizedBox(height: 8),
              _summaryRow("Delivery Fee", "Rs. ${cartController.deliveryFee}"),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Divider(thickness: 1),
              ),
              _summaryRow(
                "Total Amount",
                "Rs. ${cartController.totalAmount}",
                isBold: true,
                isTotal: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    bool isBold = false,
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 17 : 15,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? Colors.black : Colors.grey.shade700,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 15,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? Colors.teal : Colors.black,
          ),
        ),
      ],
    );
  }
}
