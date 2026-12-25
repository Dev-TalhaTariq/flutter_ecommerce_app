import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/manage_order_controller.dart';

class OrderFilterBar extends StatelessWidget {
  const OrderFilterBar({super.key, required this.c});

  final AdminOrderController c;

  static const _sortLabels = {
    OrderSort.newest: 'Newest first',
    OrderSort.oldest: 'Oldest first',
    OrderSort.amountHigh: 'Amount: High to Low',
    OrderSort.amountLow: 'Amount: Low to High',
    OrderSort.nameAZ: 'Name: A to Z',
  };

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final status in ['All', 'Unfulfilled', 'Fulfilled'])
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: Obx(
                  () => ChoiceChip(
                label: Text(status == 'All' ? 'All Orders' : status),
                selected: c.filterStatus.value == status,
                onSelected: (_) => c.filterStatus.value = status,
              ),
            ),
          ),
        const Spacer(),
        Obx(
              () => DropdownButton<OrderSort>(
            value: c.sortBy.value,
            items: [
              for (final e in _sortLabels.entries)
                DropdownMenuItem(value: e.key, child: Text(e.value)),
            ],
            onChanged: (v) {
              if (v != null) c.sortBy.value = v;
            },
          ),
        ),
      ],
    );
  }
}
