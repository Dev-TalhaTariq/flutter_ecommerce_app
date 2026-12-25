import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AddressFormActions extends StatelessWidget {
  final bool isDefault;
  final ValueChanged<bool> onDefaultChanged;
  final String buttonLabel;
  final RxBool isSaving;
  final VoidCallback onSave;

  const AddressFormActions({
    super.key,
    required this.isDefault,
    required this.onDefaultChanged,
    required this.buttonLabel,
    required this.isSaving,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: isDefault,
          onChanged: onDefaultChanged,
          title: const Text("Set as default address"),
          activeThumbColor: AppColors.primary,
        ),
        const SizedBox(height: AppSpacing.md),
        AuthPrimaryButton(
          label: buttonLabel,
          isLoading: isSaving,
          onPressed: onSave,
        ),
      ],
    );
  }
}
