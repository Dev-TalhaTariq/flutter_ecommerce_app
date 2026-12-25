import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/bundle_product_card.dart';
import 'package:new_ecommerce_app/customer_app/features/store/controllers/bundle_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/screens/bundles/bundles.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../product/presentation/screens/product_details.dart';

class HomePageBundles extends StatelessWidget {
  const HomePageBundles({super.key});

  @override
  Widget build(BuildContext context) {
    final bundleController = Get.find<BundleController>();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Discounted Bundles",
                style: Theme.of(context).textTheme.titleLarge),
            TextButton(
              onPressed: () => Get.to(() => const BundlesScreen()),
              child: Text("View All",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.primary)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Obx(() {
          if (bundleController.isLoading.value) {
            return const SizedBox(
                height: 375,
                child: Center(
                    child: CircularProgressIndicator(
                        color: AppColors.primary)));
          }
          if (bundleController.bundleList.isEmpty) {
            return const SizedBox.shrink();
          }

          return SizedBox(
            height: 375,
            child: ListView.builder(
              itemCount: bundleController.bundleList.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (_, index) {
                final bundle = bundleController.bundleList[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: BundleProductCard(
                    item: bundle,
                    onTap: () => Get.to(() => ProductDetails(product: bundle)),
                  ),
                );
              },
            ),
          );
        }),
        const SizedBox(height: 50),
      ],
    );
  }
}