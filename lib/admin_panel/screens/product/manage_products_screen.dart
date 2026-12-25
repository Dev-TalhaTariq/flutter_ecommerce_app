import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/product/manage_products_controller.dart';
import '../../widgets/menu_sidebar.dart';
import '../../widgets/products/product_filter_bar.dart';
import '../../widgets/products/product_grid.dart';
import '../../widgets/products/product_tabs_bar.dart';
import '../../widgets/shared/panel_app_bar.dart';

class ManageProductsScreen extends StatelessWidget {
  const ManageProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ManageProductsController());
    return Scaffold(
      backgroundColor: AdminColors.background,
      body: Row(
        children: [
          const MenuSidebar(),
          const VerticalDivider(width: 1, color: AdminColors.border),
          Expanded(
            child: Column(
              children: [
                const PanelAppBar(title: 'Manage Products'),
                ProductTabsBar(c: c),
                ProductFilterBar(c: c),
                const Divider(height: 1),
                Expanded(child: ProductGrid(c: c)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
