import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/store/controllers/bundle_controller.dart';
import '../../../../product/presentation/widgets/bundle_product_card.dart';

class BundlesScreen extends StatelessWidget {
  const BundlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BundleController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text("Discounted Bundles", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {

        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }


        if (controller.bundleList.isEmpty) {
          return const Center(child: Text("No Bundles Available"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(24),
          itemCount: controller.bundleList.length,
          itemBuilder: (context, index) {
            final bundleItem = controller.bundleList[index];
            return BundleProductCard(
              item: bundleItem,
              onTap: () => Get.to(() => BundleProductCard(item: bundleItem)),
            );
          },
        );
      }),
    );
  }
}