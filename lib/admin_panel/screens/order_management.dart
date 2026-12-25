import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shared/constants/app_spacing.dart';
import '../core/theme/admin_colors.dart';
import '../controller/manage_order_controller.dart';
import '../widgets/menu_sidebar.dart';
import '../widgets/order_details_drawer.dart';
import '../widgets/orders/order_action_bar.dart';
import '../widgets/orders/order_filter_bar.dart';
import '../widgets/orders_table.dart';
import '../widgets/pagination.dart';
import '../widgets/shared/empty_state.dart';
import '../widgets/shared/panel_app_bar.dart';

class OrderManagementScreen extends StatefulWidget {
  const OrderManagementScreen({super.key});

  @override
  State<OrderManagementScreen> createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends State<OrderManagementScreen> {
  final c = Get.find<AdminOrderController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => c.resetFilters());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const OrderDetailsDrawer(),
      backgroundColor: AdminColors.background,
      body: Row(
        children: [
          const MenuSidebar(),
          Expanded(
            child: Column(
              children: [
                const PanelAppBar(title: 'Orders Management'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        OrderActionBar(c: c),
                        const SizedBox(height: AppSpacing.lg),
                        OrderFilterBar(c: c),
                        const SizedBox(height: AppSpacing.lg),
                        Obx(_list),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _list() {
    if (c.isLoading.value) return const CircularProgressIndicator();
    if (c.hasError.value) {
      return TextButton(
        onPressed: c.listenOrders,
        child: const Text('Could not load orders. Try again'),
      );
    }
    final orders = c.visibleOrders.toList();
    if (orders.isEmpty) return const EmptyState();
    return Column(
      children: [
        OrdersTable(orders: c.getPaginatedOrders(orders)),
        const SizedBox(height: AppSpacing.xl),
        Pagination(totalItems: orders.length),
      ],
    );
  }
}