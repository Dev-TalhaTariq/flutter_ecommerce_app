import 'package:flutter/material.dart';
import '../../../customer_app/features/orders/models/orders_model.dart';
import '../../controller/manage_order_controller.dart';
import '../shared/detail_widgets.dart';
import '../shared/status_badge.dart';

class StatusSection extends StatelessWidget {
  const StatusSection({super.key, required this.order, required this.c});

  final OrderModel order;
  final AdminOrderController c;

  @override
  Widget build(BuildContext context) {
    return DetailSection(
      title: 'Status',
      children: [
        StatusBadge(
          isFulfilled: order.fulfillmentStatus,
          onTap: () =>
              c.toggleFulfillment(order.orderId, order.fulfillmentStatus),
        ),
        DropdownButton<OrderDeliveryStatus>(
          value: order.deliveryStatus,
          isExpanded: true,
          items: [
            for (final s in OrderDeliveryStatus.values)
              DropdownMenuItem(value: s, child: Text(deliveryStatusLabel(s))),
          ],
          onChanged: (v) {
            if (v != null) c.updateDeliveryStatus(order.orderId, v);
          },
        ),
      ],
    );
  }
}
