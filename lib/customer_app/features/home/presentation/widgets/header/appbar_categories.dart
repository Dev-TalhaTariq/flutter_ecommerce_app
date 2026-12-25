import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/store/controllers/categories_controller.dart';

import '../../../../../../shared/constants/app_colors.dart';
import '../../../../store/presentation/screens/category_products_screen.dart';

class AppBarCategories extends StatelessWidget {
  const AppBarCategories({super.key});

  IconData _icon(String catName) {
    switch (catName.trim()) {
      case "Joints & Muscles":
        return Iconsax.health;
      case "Depression & Anxiety":
        return Iconsax.mask;
      case "Sleep & Relaxation":
        return Iconsax.moon;
      case "Headache":
        return Iconsax.flash_1;
      case "Stomach & Piles":
        return Iconsax.omega_circle;
      case "Neuropathy":
        return Iconsax.activity;
      case "Sciatica":
        return Iconsax.man;
      default:
        return Iconsax.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cat = Get.find<CategoryController>();
    const onHeader = AppColors.textOnPrimary;

    return Obx(() {
      if (cat.isLoading.value) {
        return const SizedBox(
          height: 102,
          child: Center(child: CircularProgressIndicator(color: onHeader)),
        );
      }
      return SizedBox(
        height: 102,
        child: ListView.builder(
          itemCount: cat.categoriesList.length,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          itemBuilder: (_, index) {
            final name = cat.categoriesList[index];
            return GestureDetector(
              onTap: () =>
                  Get.to(() => CategoryProductsScreen.forCategory(name)),
              child: Container(
                width: 85,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: onHeader.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: onHeader.withValues(alpha: 0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Icon(_icon(name), color: onHeader, size: 27),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: onHeader,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
