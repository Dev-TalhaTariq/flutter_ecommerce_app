import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../shared/constants/app_spacing.dart';
import '../core/theme/admin_colors.dart';
import '../auth/admin_role.dart';
import '../auth/controllers/admin_auth_controller.dart';
import '../controller/analytics_controller.dart';
import '../widgets/analytics/report_section.dart';
import '../widgets/analytics/summary_cards.dart';
import '../widgets/menu_sidebar.dart';
import '../widgets/shared/empty_state.dart';
import '../widgets/shared/panel_app_bar.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allowed = AdminAuthController.instance.can(Permission.viewAnalytics);
    return Scaffold(
      backgroundColor: AdminColors.background,
      body: Row(
        children: [
          const MenuSidebar(),
          const VerticalDivider(width: 1, color: AdminColors.border),
          Expanded(
            child: Column(
              children: [
                const PanelAppBar(title: 'Analytics & Reports'),
                Expanded(
                  child: allowed
                      ? GetBuilder<AnalyticsController>(
                          builder: (controller) {
                            if (controller.loadError != null) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const EmptyState(
                                    message: 'Could not load orders.',
                                    icon: Iconsax.warning_2,
                                  ),
                                  TextButton(
                                    onPressed: controller.retry,
                                    child: const Text('Retry'),
                                  ),
                                ],
                              );
                            }
                            if (controller.isLoading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            if (controller.totalOrders == 0) {
                              return const EmptyState(
                                message: 'No data yet.',
                                icon: Iconsax.chart_21,
                              );
                            }
                            return _report(controller);
                          },
                        )
                      : const EmptyState(
                          message: 'You do not have access to analytics.',
                          icon: Iconsax.lock,
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _report(AnalyticsController c) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          SummaryCards(c: c, totalOrders: c.totalOrders),
          const SizedBox(height: AppSpacing.xl),
          ReportSection(c: c),
        ],
      ),
    );
  }
}
