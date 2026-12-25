import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_card.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/screens/store.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../product/presentation/screens/product_details.dart';
import '../../controllers/home_controller.dart';

class MoreFromStore extends StatelessWidget {
  const MoreFromStore({super.key});

  @override
  Widget build(BuildContext context) {
    final home = Get.find<HomeController>();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("More from Store",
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
        Obx(() {
          if (home.isLoading.value) {
            return const SizedBox(
                height: 300,
                child: Center(
                    child: CircularProgressIndicator(
                        color: AppColors.primary)));
          }
          if (home.moreProducts.isEmpty) return const SizedBox.shrink();

          return SizedBox(
            height: 306,
            child: ListView.builder(
              itemCount: home.moreProducts.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (_, index) {
                final product = home.moreProducts[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ProductCard(
                    item: product,
                    onTap: () =>
                        Get.to(() => ProductDetails(product: product)),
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