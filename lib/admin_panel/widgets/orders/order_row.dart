import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../../customer_app/features/orders/models/orders_model.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/manage_order_controller.dart';
import '../shared/status_badge.dart';

class OrderTableLine extends StatelessWidget {
  const OrderTableLine({
    super.key,
    required this.check,
    required this.cells,
    this.color,
  });

  final Widget check;
  final List<Widget> cells;
  final Color? color;

  static const _flex = [2, 3, 2, 2, 1];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          SizedBox(width: 40, child: check),
          for (var i = 0; i < cells.length; i++)
            Expanded(
              flex: _flex[i],
              child: Align(alignment: Alignment.centerLeft, child: cells[i]),
            ),
        ],
      ),
    );
  }
}

class OrderRow extends StatelessWidget {
  const OrderRow({super.key, required this.order, required this.c});

  final OrderModel order;
  final AdminOrderController c;

  @override
  Widget build(BuildContext context) {
    final id = order.orderId;
    final shortId = id.length > 5 ? id.substring(id.length - 5) : id;
    return Obx(() {
      final selected = c.selectedOrderIds.contains(id);
      return OrderTableLine(
        color: selected ? AdminColors.accentSoft : null,
        check: Checkbox(
          value: selected,
          onChanged: (_) => c.toggleSelection(id),
        ),
        cells: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SelectableText('#${shortId.toUpperCase()}'),
              if (order.isCancelledOrReturned)
                Text(
                  deliveryStatusLabel(order.deliveryStatus),
                  style: const TextStyle(color: AdminColors.danger),
                ),
            ],
          ),
          SelectableText(order.fullName),
          SelectableText('Rs. ${order.totalAmount}'),
          StatusBadge(
            isFulfilled: order.fulfillmentStatus,
            compact: true,
            onTap: () => c.toggleFulfillment(id, order.fulfillmentStatus),
          ),
          IconButton(
            tooltip: 'View details',
            icon: const Icon(Icons.remove_red_eye_outlined, size: 18),
            onPressed: () {
              c.selectOrder(order);
              Scaffold.of(context).openEndDrawer();
            },
          ),
        ],
      );
    });
  }
}
