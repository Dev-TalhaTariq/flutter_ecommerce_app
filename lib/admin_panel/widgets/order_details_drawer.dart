import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shared/constants/app_spacing.dart';
import '../core/theme/admin_colors.dart';
import '../controller/manage_order_controller.dart';
import './drawer/order_items.dart';
import './drawer/status_section.dart';
import './drawer/tracking_editor.dart';
import './shared/detail_widgets.dart';

class OrderDetailsDrawer extends StatelessWidget {
  const OrderDetailsDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AdminOrderController>();
    return Drawer(
      width: AppSpacing.drawerWidth,
      backgroundColor: AdminColors.surface,
      child: Obx(() {
        final order = c.selectedOrderForDetails.value;
        if (order == null) {
          return const Center(child: Text('No order selected'));
        }
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            ListTile(
              title: const Text('Order Details'),
              subtitle: SelectableText('#${order.orderId.toUpperCase()}'),
              trailing: const CloseButton(),
            ),
            const Divider(),
            StatusSection(order: order, c: c),
            const Divider(),
            DetailSection(
              title: 'Courier & Tracking',
              children: [
                TrackingEditor(
                  key: ValueKey(
                    '${order.orderId}|${order.courierName}|'
                        '${order.trackingNumber}',
                  ),
                  order: order,
                  c: c,
                ),
              ],
            ),
            const Divider(),
            DetailSection(
              title: 'Customer',
              children: [
                DetailRow(label: 'User ID', value: order.userId),
                DetailRow(label: 'Full Name', value: order.fullName),
                DetailRow(label: 'Phone', value: order.phone),
                DetailRow(label: 'City', value: order.city),
                DetailRow(label: 'Address', value: order.address),
              ],
            ),
            const Divider(),
            DetailSection(
              title: 'Order Items',
              children: [OrderItems(items: order.items)],
            ),
            DetailRow(
              label: 'Total Amount',
              value: 'Rs. ${order.totalAmount}',
              isBold: true,
            ),
          ],
        );
      }),
    );
  }
}
