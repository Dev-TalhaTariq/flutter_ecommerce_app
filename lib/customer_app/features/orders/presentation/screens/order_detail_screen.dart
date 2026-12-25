import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../../../core/theme/app_snackbar.dart';
import '../../models/orders_model.dart';
import '../widgets/delivery_timeline.dart';

class OrderDetailScreen extends StatelessWidget {
  final OrderModel order;
  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Order Details")),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          _section(
            context,
            "Delivery Status",
            DeliveryTimeline(current: order.deliveryStatus),
          ),
          if (order.trackingNumber.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _trackingCard(context),
          ],
          const SizedBox(height: AppSpacing.md),
          _section(context, "Items", Column(children: _items(context))),
          const SizedBox(height: AppSpacing.md),
          _section(
            context,
            "Delivery Address",
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.fullName,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  order.address,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textSecondary(context)),
                ),
                if (order.phone.isNotEmpty)
                  Text(
                    order.phone,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.textSecondary(context)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _section(
            context,
            "Summary",
            Column(
              children: [
                _row(
                  context,
                  "Items total",
                  "Rs ${order.totalAmount.toStringAsFixed(0)}",
                ),
                const SizedBox(height: 4),
                _row(
                  context,
                  "Total",
                  "Rs ${order.totalAmount.toStringAsFixed(0)}",
                  bold: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _trackingCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: AppSpacing.brLg,
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        children: [
          const Icon(Iconsax.truck, color: AppColors.primary, size: 22),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.courierName.isEmpty ? "Courier" : order.courierName,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.textMuted(context)),
                ),
                Text(
                  order.trackingNumber,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Iconsax.copy, size: 18),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: order.trackingNumber));
              AppSnackbar.success("Tracking number copied.");
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _items(BuildContext context) {
    final items = order.items;
    if (items.isEmpty) {
      return [
        Text(
          "No items.",
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.textMuted(context)),
        ),
      ];
    }
    return items.map<Widget>((item) {
      final title = item['title']?.toString() ?? 'Item';
      final quantity = item['quantity']?.toString() ?? '1';
      final rawPrice = item['price'];
      final price = rawPrice is num
          ? rawPrice
          : double.tryParse(rawPrice?.toString() ?? '') ?? 0;
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "$title  ×$quantity",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text(
              "Rs $price",
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _row(
    BuildContext context,
    String label,
    String value, {
    bool bold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.textSecondary(context)),
        ),
        Text(
          value,
          style: bold
              ? Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: AppColors.primary)
              : Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _section(BuildContext context, String title, Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: AppSpacing.brLg,
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}
