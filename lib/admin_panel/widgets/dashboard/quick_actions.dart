import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../auth/admin_role.dart';
import '../../auth/controllers/admin_auth_controller.dart';
import '../../controller/navigation_controller.dart';
import '../../controller/product/add_product_controller.dart';
import '../../screens/product/product_form_screen.dart';
import '../shared/app_button.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AdminAuthController.instance;
    return Obx(
          () => Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.md,
        children: [
          AppButton.outline(
            label: 'View Orders',
            icon: Iconsax.receipt,
            onPressed: () => Get.find<NavigationController>().open(AdminSection.orders),
          ),
          if (auth.can(Permission.editProducts))
            AppButton.primary(
              label: 'Add Product',
              icon: Iconsax.add,
              onPressed: () => Get.to(
                    () => ProductFormScreen(
                  controller: Get.put(AddProductController()),
                ),
              ),
            ),
          if (auth.can(Permission.viewProducts))
            AppButton.outline(
              label: 'Manage Products',
              icon: Iconsax.box,
              onPressed: () => Get.find<NavigationController>().open(AdminSection.products),
            ),
        ],
      ),
    );
  }
}
