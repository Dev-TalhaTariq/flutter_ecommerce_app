import 'package:flutter/material.dart';

class CartPromoCodeSection extends StatelessWidget {
  final Color primary;

  const CartPromoCodeSection({super.key, required this.primary});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Promo Code",
              fillColor: Colors.white,
              filled: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          ),
          child: const Text("Apply", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
