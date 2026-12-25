import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';

import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/analytics_controller.dart';
import '../shared/stat_card.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key, required this.c, required this.totalOrders});

  final AnalyticsController c;
  final int totalOrders;

  @override
  Widget build(BuildContext context) {
    final fulfilled = c.fulfilledCount;
    return ResponsiveGridList(
      horizontalGridSpacing: AppSpacing.md,
      verticalGridSpacing: AppSpacing.md,
      horizontalGridMargin: 0,
      verticalGridMargin: 0,
      minItemWidth: 220,
      listViewBuilderOptions: ListViewBuilderOptions(shrinkWrap: true),
      children: [
        StatCard(
          label: 'Total Revenue',
          value: c.totalRevenue,
          icon: Iconsax.money_recive,
          prefix: 'Rs. ',
        ),
        StatCard(
          label: 'Total Orders',
          value: totalOrders,
          icon: Iconsax.shopping_bag,
        ),
        StatCard(
          label: 'Units Sold',
          value: c.totalUnitsSold,
          icon: Iconsax.box,
        ),
        StatCard(
          label: 'Fulfilled',
          value: fulfilled,
          icon: Iconsax.tick_circle,
          accent: AdminColors.success,
        ),
        StatCard(
          label: 'Unfulfilled',
          value: c.pendingCount,
          icon: Iconsax.clock,
          accent: AdminColors.warning,
        ),
      ],
    );
  }
}
