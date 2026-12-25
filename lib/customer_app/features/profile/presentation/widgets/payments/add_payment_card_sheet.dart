import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/core/utils/validators.dart';
import 'package:new_ecommerce_app/customer_app/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:new_ecommerce_app/customer_app/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/models/saved_payment_card.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AddPaymentCardSheet extends StatefulWidget {
  final ValueChanged<SavedPaymentCard> onSave;

  const AddPaymentCardSheet({super.key, required this.onSave});

  @override
  State<AddPaymentCardSheet> createState() => _AddPaymentCardSheetState();
}

class _AddPaymentCardSheetState extends State<AddPaymentCardSheet> {
  final _holder = TextEditingController();
  final _number = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _saving = false.obs;

  @override
  void dispose() {
    _holder.dispose();
    _number.dispose();
    _expiry.dispose();
    _cvv.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.lg + MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.border(context),
                  borderRadius: AppSpacing.brPill,
                ),
              ),
            ),
            Text("Add Card", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            AuthTextField(
              controller: _holder,
              label: "Cardholder Name",
              hint: "Name on card",
              icon: Icons.person_outline,
              validator: (value) => AppValidators.notEmpty(value, "Name"),
            ),
            const SizedBox(height: AppSpacing.md),
            AuthTextField(
              controller: _number,
              label: "Card Number",
              hint: "1234 5678 9012 3456",
              icon: Iconsax.card,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(16),
              ],
              validator: (value) => (value ?? "").length < 12
                  ? "Enter a valid card number"
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: AuthTextField(
                    controller: _expiry,
                    label: "Expiry",
                    hint: "MM/YY",
                    icon: Iconsax.calendar,
                    validator: (value) =>
                        AppValidators.notEmpty(value, "Expiry"),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AuthTextField(
                    controller: _cvv,
                    label: "CVV",
                    hint: "123",
                    icon: Iconsax.lock,
                    isPassword: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    validator: (value) =>
                        (value ?? "").length < 3 ? "Invalid" : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthPrimaryButton(
              label: "Save Card",
              isLoading: _saving,
              onPressed: () {
                if (!_formKey.currentState!.validate()) return;
                final number = _number.text.trim();
                widget.onSave(
                  SavedPaymentCard(
                    "Card",
                    number.length >= 4
                        ? number.substring(number.length - 4)
                        : number,
                    _holder.text.trim(),
                    _expiry.text.trim(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
