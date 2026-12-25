import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/core/widgets/fade_slide_in.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/models/saved_payment_card.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/presentation/widgets/payments/add_payment_card_sheet.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/presentation/widgets/payments/payment_card_tile.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final _cards = <SavedPaymentCard>[
    const SavedPaymentCard("Visa", "4242", "Your Name", "08/27"),
  ];

  void _addCardSheet() {
    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      AddPaymentCardSheet(
        onSave: (card) {
          setState(() => _cards.add(card));
          Get.back();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment Options")),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addCardSheet,
        backgroundColor: AppColors.primary,
        icon: const Icon(Iconsax.add, color: AppColors.textOnPrimary),
        label: const Text(
          "Add Card",
          style: TextStyle(color: AppColors.textOnPrimary),
        ),
      ),
      body: _cards.isEmpty
          ? _empty(context)
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                100,
              ),
              children: [
                for (int index = 0; index < _cards.length; index++)
                  FadeSlideIn(
                    delay: Duration(milliseconds: 80 * index),
                    child: PaymentCardTile(
                      card: _cards[index],
                      onDelete: () => setState(() => _cards.removeAt(index)),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _empty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Iconsax.card, size: 64, color: AppColors.textMuted(context)),
          const SizedBox(height: AppSpacing.md),
          Text(
            "No saved cards",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
