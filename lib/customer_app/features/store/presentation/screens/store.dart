import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/store/controllers/store_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/widgets/store_cart_action.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/widgets/store_product_grid.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/widgets/store_sort_selector.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/widgets/store_tabs.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class Store extends StatelessWidget {
  const Store({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StoreController());
    final searchController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFFF2F7F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2F7F8),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "Store",
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: const [StoreCartAction()],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: searchController,
                onChanged: controller.searchProducts,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Search for products",
                  hintStyle: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(color: Colors.grey),
                  prefixIcon: const Icon(
                    Iconsax.search_normal,
                    color: Colors.grey,
                  ),
                  suffixIcon: Obx(
                    () => controller.searchQuery.value.isEmpty
                        ? const SizedBox.shrink()
                        : IconButton(
                            onPressed: () {
                              searchController.clear();
                              controller.searchProducts('');
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: AppSpacing.brLg,
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              const StoreTabs(),
              const SizedBox(height: AppSpacing.md),
              StoreSortSelector(controller: controller),
              const SizedBox(height: AppSpacing.md),
              StoreProductGrid(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}
