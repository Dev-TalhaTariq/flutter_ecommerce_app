import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../../customer_app/features/orders/models/orders_model.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/customers_controller.dart';
import '../shared/status_badge.dart';

class OrderHistory extends StatefulWidget {
  const OrderHistory({super.key, required this.c, required this.customer});

  final CustomersController c;
  final CustomerEntry customer;

  @override
  State<OrderHistory> createState() => _OrderHistoryState();
}

class _OrderHistoryState extends State<OrderHistory> {
  late final _stream = widget.c.ordersForCustomer(widget.customer);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<OrderModel>>(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) return const Text('Could not load orders.');
        final orders = snapshot.data;
        if (orders == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (orders.isEmpty) return const Text('No orders found.');
        return Column(children: [for (final o in orders) _OrderTile(order: o)]);
      },
    );
  }
}

class _OrderTile extends StatelessWidget {
  final OrderModel order;
  const _OrderTile({required this.order});

  @override
  Widget build(BuildContext context) {
    final shortId = order.orderId.length >= 5
        ? order.orderId.substring(order.orderId.length - 5).toUpperCase()
        : order.orderId.toUpperCase();
    final date =
        "${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}";

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AdminColors.surfaceAlt,
        borderRadius: AppSpacing.brMd,
        border: Border.all(color: AdminColors.border),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("#$shortId",
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AdminColors.textPrimary)),
              Text(date,
                  style: const TextStyle(
                      fontSize: 11, color: AdminColors.textMuted)),
            ],
          ),
          const Spacer(),
          Text("Rs. ${order.totalAmount}",
              style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AdminColors.textPrimary)),
          const SizedBox(width: AppSpacing.md),
          StatusBadge(isFulfilled: order.fulfillmentStatus, compact: true),
        ],
      ),
    );
  }
}
