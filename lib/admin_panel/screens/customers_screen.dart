import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../core/theme/admin_colors.dart';
import '../controller/customers_controller.dart';
import '../widgets/customers/customers_table.dart';
import '../widgets/customers/customers_toolbar.dart';
import '../widgets/menu_sidebar.dart';
import '../widgets/shared/empty_state.dart';
import '../widgets/shared/panel_app_bar.dart';
import './customer_detail_drawer.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomersController>(
      init: CustomersController(),
      builder: (c) => Scaffold(
        backgroundColor: AdminColors.background,
        endDrawer: Obx(() {
          final selected = c.selectedCustomer.value;
          return selected == null
              ? const Drawer(child: Center(child: Text('No customer')))
              : CustomerDetailDrawer(customer: selected);
        }),
        body: Row(
          children: [
            const MenuSidebar(),
            const VerticalDivider(width: 1, color: AdminColors.border),
            Expanded(
              child: Column(
                children: [
                  const PanelAppBar(title: 'Customers'),
                  CustomersToolbar(c: c),
                  Expanded(child: _list(c)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _list(CustomersController c) {
    return StreamBuilder<List<CustomerEntry>>(
      stream: c.customersStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('Could not load customers.'));
        }
        final all = snapshot.data;
        if (all == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (all.isEmpty) {
          return const EmptyState(
            message: 'No customers yet.',
            icon: Iconsax.user,
          );
        }
        return Obx(() {
          final list = c.filterAndSort(all);
          return list.isEmpty
              ? const EmptyState()
              : CustomersTable(c: c, list: list);
        });
      },
    );
  }
}
