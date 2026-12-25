import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';

import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/analytics_controller.dart';
import '../shared/stat_card.dart';

class DashboardCards extends StatelessWidget {
  const DashboardCards({
    super.key,
    required this.a,
    required this.totalOrders,
    required this.showRevenue,
  });

  final AnalyticsController a;
  final int totalOrders;
  final bool showRevenue;

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      horizontalGridSpacing: AppSpacing.md,
      verticalGridSpacing: AppSpacing.md,
      horizontalGridMargin: 0,
      verticalGridMargin: 0,
      minItemWidth: 220,
      listViewBuilderOptions: ListViewBuilderOptions(shrinkWrap: true),
      children: [
        if (showRevenue)
          StatCard(
            label: 'Total Revenue',
            value: a.totalRevenue,
            icon: Iconsax.money_recive,
            prefix: 'Rs. ',
          ),
        StatCard(
          label: 'Total Orders',
          value: totalOrders,
          icon: Iconsax.shopping_bag,
        ),
        StatCard(
          label: 'Pending Orders',
          value: a.pendingCount,
          icon: Iconsax.clock,
          accent: AdminColors.warning,
        ),
        StatCard(
          label: 'Units Sold',
          value: a.totalUnitsSold,
          icon: Iconsax.box,
        ),
      ],
    );
  }
}
