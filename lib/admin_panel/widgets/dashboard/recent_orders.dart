import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../customer_app/features/orders/models/orders_model.dart';
import '../../controller/navigation_controller.dart';
import '../shared/status_badge.dart';
import './dashboard_card.dart';

class RecentOrders extends StatelessWidget {
  const RecentOrders({super.key, required this.orders});

  final List<OrderModel> orders;

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      title: 'Recent Orders',
      onSeeAll: () => Get.find<NavigationController>().open(AdminSection.orders),
      children: [
        if (orders.isEmpty) const Text('No orders yet.'),
        for (final o in orders.take(5))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(o.fullName, overflow: TextOverflow.ellipsis),
                ),
                Expanded(flex: 2, child: Text('Rs. ${o.totalAmount}')),
                StatusBadge(isFulfilled: o.fulfillmentStatus, compact: true),
              ],
            ),
          ),
      ],
    );
  }
}
