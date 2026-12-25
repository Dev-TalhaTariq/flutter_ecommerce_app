import 'package:flutter/material.dart';

import 'checkout_section_title.dart';

class CheckoutCustomerDetails extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController cityController;
  final TextEditingController addressController;

  const CheckoutCustomerDetails({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.cityController,
    required this.addressController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CheckoutSectionTitle("Customer Details"),
        const SizedBox(height: 15),
        _textField(
          controller: nameController,
          hint: "Full Name",
          icon: Icons.person_outline,
        ),
        const SizedBox(height: 15),
        _textField(
          controller: phoneController,
          hint: "Phone Number (e.g. 03001234567)",
          icon: Icons.phone_android_outlined,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 15),
        _textField(
          controller: cityController,
          hint: "City",
          icon: Icons.location_city_outlined,
        ),
        const SizedBox(height: 15),
        _textField(
          controller: addressController,
          hint: "Full Shipping Address",
          icon: Icons.home_outlined,
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Padding(
          padding: EdgeInsets.only(bottom: maxLines > 1 ? 40 : 0),
          child: Icon(icon, size: 22, color: Colors.grey.shade600),
        ),
        alignLabelWithHint: true,
      ),
    );
  }
}
