import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:new_ecommerce_app/customer_app/core/utils/validators.dart';
import 'package:new_ecommerce_app/customer_app/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AddressFormFields extends StatelessWidget {
  final TextEditingController label;
  final TextEditingController name;
  final TextEditingController phone;
  final TextEditingController addressLine;
  final TextEditingController city;
  final TextEditingController state;
  final TextEditingController postalCode;
  final TextEditingController country;
  final VoidCallback onCountrySubmitted;

  const AddressFormFields({
    super.key,
    required this.label,
    required this.name,
    required this.phone,
    required this.addressLine,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.onCountrySubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AuthTextField(
          controller: label,
          label: "Label",
          hint: "Home, Office...",
          icon: Icons.label_outline,
          textInputAction: TextInputAction.next,
          validator: (value) => AppValidators.notEmpty(value, "Label"),
        ),
        const SizedBox(height: AppSpacing.md),
        AuthTextField(
          controller: name,
          label: "Recipient Name",
          hint: "Who receives the order",
          icon: Icons.person_outline,
          textInputAction: TextInputAction.next,
          validator: (value) => AppValidators.notEmpty(value, "Name"),
        ),
        const SizedBox(height: AppSpacing.md),
        AuthTextField(
          controller: phone,
          label: "Phone",
          hint: "03xxxxxxxxx",
          icon: Icons.call_outlined,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: AppValidators.phone,
        ),
        const SizedBox(height: AppSpacing.md),
        AuthTextField(
          controller: addressLine,
          label: "Address",
          hint: "House #, street, area",
          icon: Icons.home_outlined,
          textInputAction: TextInputAction.next,
          validator: (value) => AppValidators.notEmpty(value, "Address"),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: AuthTextField(
                controller: city,
                label: "City",
                hint: "City",
                icon: Icons.location_city_outlined,
                textInputAction: TextInputAction.next,
                validator: (value) => AppValidators.notEmpty(value, "City"),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: AuthTextField(
                controller: state,
                label: "State",
                hint: "Province",
                icon: Icons.map_outlined,
                textInputAction: TextInputAction.next,
                validator: (value) => AppValidators.notEmpty(value, "State"),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: AuthTextField(
                controller: postalCode,
                label: "Postal Code",
                hint: "Zip",
                icon: Icons.markunread_mailbox_outlined,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: (value) =>
                    AppValidators.notEmpty(value, "Postal code"),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: AuthTextField(
                controller: country,
                label: "Country",
                hint: "Country",
                icon: Icons.public_outlined,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => onCountrySubmitted(),
                validator: (value) => AppValidators.notEmpty(value, "Country"),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
