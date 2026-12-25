import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../auth/admin_role.dart';
import '../../auth/controllers/admin_auth_controller.dart';
import '../../controller/product/add_product_controller.dart';
import '../../controller/product/manage_products_controller.dart';
import '../../screens/product/product_form_screen.dart';
import '../shared/app_button.dart';

class ProductTabsBar extends StatelessWidget {
  const ProductTabsBar({super.key, required this.c});

  final ManageProductsController c;

  @override
  Widget build(BuildContext context) {
    final canEdit = AdminAuthController.instance.can(Permission.editProducts);
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Obx(() {
        final tab = c.selectedTab.value;
        final isBundle = tab == 'Bundles';
        return Row(
          children: [
            for (final name in ['Products', 'Bundles'])
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: ChoiceChip(
                  label: Text(name),
                  selected: tab == name,
                  onSelected: (_) => c.selectedTab.value = name,
                ),
              ),
            const Spacer(),
            if (canEdit)
              AppButton.primary(
                label: isBundle ? 'ADD NEW BUNDLE' : 'ADD NEW PRODUCT',
                icon: Iconsax.add,
                onPressed: () => Get.to(
                      () => ProductFormScreen(
                    controller: Get.put(
                      AddProductController(bundleMode: isBundle),
                    ),
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}
