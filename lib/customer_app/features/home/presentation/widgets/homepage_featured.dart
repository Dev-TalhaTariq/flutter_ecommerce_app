import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_card.dart';
import 'package:new_ecommerce_app/customer_app/features/home/controllers/home_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/screens/product_details.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/screens/store.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../shared/constants/app_colors.dart';

class HomePageFeatured extends StatelessWidget {
  const HomePageFeatured({super.key});

  @override
  Widget build(BuildContext context) {
    final home = Get.find<HomeController>();

    return Obx(() {
      if (home.isLoading.value) {
        return const Center(
            child: CircularProgressIndicator(color: AppColors.primary));
      }
      if (home.featuredProducts.isEmpty) return const SizedBox.shrink();

      return Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Featured Products",
                style: Theme.of(context).textTheme.titleLarge),
            TextButton(
              onPressed: () => Get.to(() => const Store()),
              child: Text("View All",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.primary)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GridView.builder(
          itemCount: home.featuredProducts.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 310,
          ),
          itemBuilder: (_, index) {
            final product = home.featuredProducts[index];
            return ProductCard(
              item: product,
              onTap: () => Get.to(() => ProductDetails(product: product)),
            );
          },
        ),
        const SizedBox(height: 50),
      ]);
    });
  }
}