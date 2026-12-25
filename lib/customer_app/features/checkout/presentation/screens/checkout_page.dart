import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/checkout/presentation/widgets/checkout_customer_details.dart';
import 'package:new_ecommerce_app/customer_app/features/checkout/presentation/widgets/checkout_order_summary.dart';
import 'package:new_ecommerce_app/customer_app/features/checkout/presentation/widgets/checkout_payment_method.dart';
import 'package:new_ecommerce_app/customer_app/features/checkout/presentation/widgets/checkout_review_items.dart';
import 'package:new_ecommerce_app/customer_app/features/checkout/presentation/widgets/checkout_submit_button.dart';
import 'package:new_ecommerce_app/customer_app/features/orders/controllers/order_controller.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final orderController = Get.put(OrderController());

    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    final cityController = TextEditingController();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text("Checkout"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CheckoutCustomerDetails(
              nameController: nameController,
              phoneController: phoneController,
              cityController: cityController,
              addressController: addressController,
            ),
            const SizedBox(height: 30),
            CheckoutReviewItems(cartController: cartController),
            const SizedBox(height: 30),
            CheckoutOrderSummary(cartController: cartController),
            const SizedBox(height: 30),
            const CheckoutPaymentMethod(),
            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: CheckoutSubmitButton(
        orderController: orderController,
        nameController: nameController,
        phoneController: phoneController,
        addressController: addressController,
        cityController: cityController,
      ),
    );
  }
}
