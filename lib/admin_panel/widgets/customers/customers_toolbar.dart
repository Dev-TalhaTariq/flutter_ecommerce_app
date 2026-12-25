import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/customers_controller.dart';
import '../shared/app_search_field.dart';

class CustomersToolbar extends StatelessWidget {
  const CustomersToolbar({super.key, required this.c});

  final CustomersController c;

  static const _labels = {
    CustomerSort.topSpender: 'Top Spenders',
    CustomerSort.mostOrders: 'Most Orders',
    CustomerSort.recent: 'Most Recent',
    CustomerSort.nameAZ: 'Name A-Z',
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          Expanded(
            child: AppSearchField(
              hint: 'Search by name, phone, city...',
              onChanged: (v) => c.searchQuery.value = v,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Obx(
                () => DropdownButton<CustomerSort>(
              value: c.sortBy.value,
              items: [
                for (final e in _labels.entries)
                  DropdownMenuItem(value: e.key, child: Text(e.value)),
              ],
              onChanged: (v) {
                if (v != null) c.sortBy.value = v;
              },
            ),
          ),
        ],
      ),
    );
  }
}
