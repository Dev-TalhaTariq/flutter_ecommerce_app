import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../shared/constants/app_spacing.dart';
import '../core/theme/admin_colors.dart';
import '../auth/controllers/admin_auth_controller.dart';
import '../controller/navigation_controller.dart';
import './menu_button.dart';

class MenuSidebar extends StatelessWidget {
  const MenuSidebar({super.key});

  static const _items = [
    (AdminSection.dashboard, Iconsax.home_2, 'Dashboard'),
    (AdminSection.orders, Iconsax.grid_2, 'Order Management'),
    (AdminSection.products, Icons.list_alt, 'Manage Products'),
    (AdminSection.analytics, Iconsax.chart_21, 'Analytics'),
    (AdminSection.customers, Iconsax.user, 'Customers'),
    (AdminSection.chats, Iconsax.message, 'Support Chats'),
    (AdminSection.settings, Iconsax.setting, 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavigationController>();
    final auth = AdminAuthController.instance;

    return Container(
      width: AppSpacing.sidebarWidth,
      height: double.infinity,
      color: AdminColors.surface,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Text(
              'ADMIN PANEL',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Obx(
                    () => Column(
                  children: [
                    for (final (section, icon, title) in _items)
                      if (auth.can(section.permission))
                        MenuButton(
                          icon: icon,
                          title: title,
                          selected: nav.selectedIndex.value == section.index,
                          onTap: () => nav.open(section),
                        ),
                  ],
                ),
              ),
            ),
          ),
          MenuButton(
            icon: Iconsax.logout,
            title: 'Logout',
            color: AdminColors.danger,
            onTap: () => _confirmLogout(context),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (yes == true) await AdminAuthController.instance.logout();
  }
}
