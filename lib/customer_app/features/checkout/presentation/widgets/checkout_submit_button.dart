import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/orders/controllers/order_controller.dart';

class CheckoutSubmitButton extends StatelessWidget {
  final OrderController orderController;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;
  final TextEditingController cityController;

  const CheckoutSubmitButton({
    super.key,
    required this.orderController,
    required this.nameController,
    required this.phoneController,
    required this.addressController,
    required this.cityController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Obx(
        () => ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            disabledBackgroundColor: Colors.teal.withOpacity(0.6),
            minimumSize: const Size(double.infinity, 55),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: orderController.isLoading.value
              ? null
              : () {
                  if (nameController.text.trim().isNotEmpty &&
                      phoneController.text.trim().isNotEmpty &&
                      addressController.text.trim().isNotEmpty &&
                      cityController.text.trim().isNotEmpty) {
                    orderController.placeOrder(
                      fullName: nameController.text.trim(),
                      phone: phoneController.text.trim(),
                      address: addressController.text.trim(),
                      city: cityController.text.trim(),
                    );
                  } else {
                    Get.snackbar(
                      "Incomplete Information",
                      "Please fill all fields to place your order.",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                      margin: const EdgeInsets.all(15),
                    );
                  }
                },
          child: orderController.isLoading.value
              ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
              : const Text(
                  "Confirm Order",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
        ),
      ),
    );
  }
}
