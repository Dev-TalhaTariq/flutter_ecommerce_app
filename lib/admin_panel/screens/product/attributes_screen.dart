import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../auth/admin_role.dart';
import '../../auth/controllers/admin_auth_controller.dart';
import '../../controller/product/attributes_controller.dart';
import '../../widgets/attributes/attribute_card.dart';
import '../../widgets/attributes/categories_card.dart';
import '../../widgets/shared/panel_app_bar.dart';

class AttributesScreen extends StatelessWidget {
  const AttributesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!AdminAuthController.instance.can(Permission.manageSettings)) {
      return const Scaffold(body: Center(child: Text('No access.')));
    }
    final c = Get.put(AttributeController());
    return Scaffold(
      backgroundColor: AdminColors.background,
      body: Column(
        children: [
          const PanelAppBar(title: 'Store Attributes'),
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: SizedBox(
                    height: 600,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: CategoriesCard(c: c)),
                        const SizedBox(width: AppSpacing.lg),
                        Expanded(
                          child: AttributeCard(
                            c: c,
                            title: 'Product Sizes',
                            icon: Iconsax.box,
                            input: c.sizeCtrl,
                            collection: 'sizes',
                            field: 'value',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.lg),
                        Expanded(
                          child: AttributeCard(
                            c: c,
                            title: 'Availability',
                            icon: Iconsax.status,
                            input: c.availabilityCtrl,
                            collection: 'availability',
                            field: 'status',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Obx(
                      () => c.isLoading.value
                      ? const Stack(
                    children: [
                      ModalBarrier(dismissible: false),
                      Center(child: CircularProgressIndicator()),
                    ],
                  )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
