import 'package:get/get.dart';

import '../auth/admin_role.dart';
import '../auth/controllers/admin_auth_controller.dart';
import '../screens/admin_chat_screen.dart';
import '../screens/analytics_screen.dart';
import '../screens/customers_screen.dart';
import '../screens/dashboard_home.dart';
import '../screens/order_management.dart';
import '../screens/product/manage_products_screen.dart';
import '../screens/settings.dart';

enum AdminSection {
  dashboard(Permission.viewDashboard),
  orders(Permission.viewOrders),
  products(Permission.viewProducts),
  analytics(Permission.viewAnalytics),
  customers(Permission.viewCustomers),
  settings(Permission.manageSettings),
  chats(Permission.viewChats);

  const AdminSection(this.permission);
  final Permission permission;
}

class NavigationController extends GetxController {
  final selectedIndex = 0.obs;

  void updateIndex(int index) => selectedIndex.value = index;

  void open(AdminSection section) {
    if (!AdminAuthController.instance.can(section.permission)) return;
    updateIndex(section.index);
    Get.offAll(
          () => switch (section) {
        AdminSection.dashboard => const DashboardHome(),
        AdminSection.orders => const OrderManagementScreen(),
        AdminSection.products => const ManageProductsScreen(),
        AdminSection.analytics => const AnalyticsScreen(),
        AdminSection.customers => const CustomersScreen(),
        AdminSection.settings => const AdminPanelSettings(),
        AdminSection.chats => const AdminChatScreen(),
      },
    );
  }
}
