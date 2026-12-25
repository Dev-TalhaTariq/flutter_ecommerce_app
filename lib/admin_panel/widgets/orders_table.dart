import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/admin_panel/widgets/orders/order_row.dart';
import '../../customer_app/features/orders/models/orders_model.dart';
import '../core/theme/admin_colors.dart';
import '../controller/manage_order_controller.dart';

class OrdersTable extends StatelessWidget {
  const OrdersTable({super.key, required this.orders});

  final List<OrderModel> orders;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AdminOrderController>();
    return Material(
      color: AdminColors.surface,
      child: Column(
        children: [
          Obx(
                () => OrderTableLine(
              color: AdminColors.surfaceAlt,
              check: Checkbox(
                value: c.areAllSelected(orders),
                onChanged: (_) => c.toggleSelectAll(orders),
              ),
              cells: [
                for (final label in [
                  'ORDER ID',
                  'CUSTOMER',
                  'AMOUNT',
                  'STATUS',
                  '',
                ])
                  Text(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
              ],
            ),
          ),
          for (final order in orders)
            OrderRow(key: ValueKey(order.orderId), order: order, c: c),
        ],
      ),
    );
  }
}
