import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../shared/constants/app_spacing.dart';
import '../core/theme/admin_colors.dart';
import '../widgets/menu_sidebar.dart';
import '../widgets/shared/app_button.dart';
import '../widgets/shared/panel_app_bar.dart';
import './product/attributes_screen.dart';

class AdminPanelSettings extends StatelessWidget {
  const AdminPanelSettings({super.key});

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
                const PanelAppBar(title: "Settings"),
                Expanded(
                  child: Center(
                    child: Container(
                      width: 360,
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      decoration: BoxDecoration(
                        color: AdminColors.surface,
                        borderRadius: AppSpacing.brLg,
                        border: Border.all(color: AdminColors.border),
                        boxShadow : AdminColors.cardShadow,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Iconsax.setting_2,
                              size: 40, color: AdminColors.accent),
                          const SizedBox(height: AppSpacing.md),
                          const Text("Store Attributes",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AdminColors.textPrimary)),
                          const SizedBox(height: 4),
                          const Text(
                              "Manage categories, sizes and availability",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 13,
                                  color: AdminColors.textSecondary)),
                          const SizedBox(height: AppSpacing.lg),
                          AppButton.primary(
                            label: "Manage Attributes",
                            icon: Iconsax.category,
                            onPressed: () =>
                                Get.to(() => const AttributesScreen()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}