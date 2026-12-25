import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/analytics_controller.dart';
import '../../models/product_sales.dart';
import '../shared/app_button.dart';
import './report_row.dart';

class ReportSection extends StatelessWidget {
  const ReportSection({super.key, required this.c});

  final AnalyticsController c;

  static const _sortLabels = {
    ReportSort.revenueHigh: 'Top Revenue',
    ReportSort.unitsHigh: 'Most Units',
    ReportSort.nameAZ: 'Name A-Z',
  };

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AdminColors.surface,
      borderRadius: AppSpacing.brMd,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  'Product Sales Report',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                Obx(
                  () => DropdownButton<ReportSort>(
                    value: c.reportSort.value,
                    items: [
                      for (final e in _sortLabels.entries)
                        DropdownMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    onChanged: (v) {
                      if (v != null) c.setReportSort(v);
                    },
                  ),
                ),
                AppButton.outline(
                  label: 'Export CSV',
                  icon: Iconsax.document_download,
                  onPressed: c.exportReport,
                ),
              ],
            ),
          ),
          const ReportRow(
            cells: ['Product', 'Units sold', 'Revenue', 'Avg price'],
            isHeader: true,
          ),
          Obx(() {
            final products = c.currentPageProducts;
            final page = c.currentReportPage.value;
            final pageCount = c.reportPageCount;
            return Column(
              children: [
                if (products.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Text('No product sales yet.'),
                  ),
                for (final product in products)
                  ReportRow(
                    cells: [
                      product.title,
                      '${product.units}',
                      'Rs. ${product.revenue.toStringAsFixed(0)}',
                      'Rs. ${product.avgPrice.toStringAsFixed(0)}',
                    ],
                  ),
                if (pageCount > 1)
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('Page $page of $pageCount'),
                        IconButton(
                          tooltip: 'Previous page',
                          onPressed: page > 1 ? c.previousReportPage : null,
                          icon: const Icon(Icons.chevron_left),
                        ),
                        IconButton(
                          tooltip: 'Next page',
                          onPressed: page < pageCount ? c.nextReportPage : null,
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
