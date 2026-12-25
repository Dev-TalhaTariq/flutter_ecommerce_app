import 'package:flutter/material.dart';

import 'checkout_section_title.dart';

class CheckoutPaymentMethod extends StatelessWidget {
  const CheckoutPaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CheckoutSectionTitle("Payment Method"),
        const SizedBox(height: 10),
        ListTile(
          leading: const Icon(Icons.payments_outlined, color: Colors.teal),
          title: const Text(
            "Cash on Delivery (COD)",
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          trailing: const Icon(Icons.check_circle, color: Colors.teal),
          tileColor: Colors.teal.withOpacity(0.05),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: Colors.teal.withOpacity(0.2)),
          ),
        ),
      ],
    );
  }
}
