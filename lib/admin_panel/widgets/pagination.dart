import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shared/constants/app_spacing.dart';
import '../controller/manage_order_controller.dart';
import './shared/app_button.dart';

class Pagination extends StatelessWidget {
  const Pagination({super.key, required this.totalItems});

  final int totalItems;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AdminOrderController>();
    return Obx(() {
      final total = c.getTotalPages(totalItems).clamp(1, 1 << 30);
      final current = c.currentPage.value.clamp(1, total);
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppButton.outline(
            label: 'Previous',
            icon: Icons.chevron_left,
            onPressed: current == 1 ? null : c.previousPage,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text('Page $current of $total'),
          ),
          AppButton.outline(
            label: 'Next',
            icon: Icons.chevron_right,
            onPressed: current == total ? null : () => c.nextPage(totalItems),
          ),
        ],
      );
    });
  }
}
