import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../auth/admin_role.dart';
import '../../auth/controllers/admin_auth_controller.dart';
import '../../controller/manage_order_controller.dart';
import '../shared/app_button.dart';
import '../shared/app_search_field.dart';

class OrderActionBar extends StatelessWidget {
  const OrderActionBar({super.key, required this.c});

  final AdminOrderController c;

  @override
  Widget build(BuildContext context) {
    final canExport = AdminAuthController.instance.can(
      Permission.viewAnalytics,
    );
    return Row(
      children: [
        Expanded(
          child: AppSearchField(
            hint: 'Search by Name, Order ID...',
            onChanged: (v) => c.searchQuery.value = v,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        if (canExport)
          Obx(
                () => AppButton.primary(
              label: 'Export CSV',
              icon: Iconsax.document_download,
              onPressed: c.isDownloadEnabled
                  ? () => c.exportCSV(c.visibleOrders.toList())
                  : null,
            ),
          ),
        Obx(() {
          final count = c.selectedOrderIds.length;
          if (count == 0) return const SizedBox.shrink();
          return Row(
            children: [
              const SizedBox(width: AppSpacing.md),
              Chip(
                label: Text('$count Selected'),
                onDeleted: c.selectedOrderIds.clear,
              ),
              PopupMenuButton<bool>(
                tooltip: 'Bulk Actions',
                onSelected: c.updateBulkStatus,
                itemBuilder: (_) => const [
                  PopupMenuItem(value: true, child: Text('Mark Fulfilled')),
                  PopupMenuItem(value: false, child: Text('Mark Unfulfilled')),
                ],
              ),
            ],
          );
        }),
      ],
    );
  }
}
