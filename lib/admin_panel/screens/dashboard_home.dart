import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/constants/app_spacing.dart';
import '../core/theme/admin_colors.dart';
import '../auth/admin_role.dart';
import '../auth/controllers/admin_auth_controller.dart';
import '../controller/analytics_controller.dart';
import '../widgets/dashboard/dashboard_cards.dart';
import '../widgets/dashboard/quick_actions.dart';
import '../widgets/dashboard/recent_orders.dart';
import '../widgets/dashboard/top_products.dart';
import '../widgets/dashboard/welcome_header.dart';
import '../widgets/menu_sidebar.dart';
import '../widgets/shared/panel_app_bar.dart';

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AdminColors.background,
      body: Row(
        children: [
          const MenuSidebar(),
          const VerticalDivider(width: 1, color: AdminColors.border),
          Expanded(
            child: Column(
              children: [
                const PanelAppBar(title: 'Dashboard'),
                Expanded(
                  child: GetBuilder<AnalyticsController>(
                    builder: (a) {
                      if (a.loadError != null) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Could not load dashboard data.'),
                              TextButton(
                                onPressed: a.retry,
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        );
                      }
                      if (a.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return _body(a);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(AnalyticsController a) {
    final seesSales = AdminAuthController.instance.can(
      Permission.viewAnalytics,
    );
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WelcomeHeader(),
          const SizedBox(height: AppSpacing.lg),
          DashboardCards(
            a: a,
            totalOrders: a.totalOrders,
            showRevenue: seesSales,
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: RecentOrders(orders: a.recentOrders)),
              if (seesSales) ...[
                const SizedBox(width: AppSpacing.lg),
                Expanded(flex: 2, child: TopProducts(analytics: a)),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const QuickActions(),
        ],
      ),
    );
  }
}
