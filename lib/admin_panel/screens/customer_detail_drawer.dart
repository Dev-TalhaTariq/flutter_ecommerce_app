import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../shared/constants/app_spacing.dart';
import '../core/theme/admin_colors.dart';
import '../controller/customers_controller.dart';
import '../widgets/customers/order_history.dart';
import '../widgets/shared/detail_widgets.dart';
import '../widgets/shared/stat_card.dart';

class CustomerDetailDrawer extends StatelessWidget {
  const CustomerDetailDrawer({super.key, required this.customer});

  final CustomerEntry customer;

  @override
  Widget build(BuildContext context) {
    String or(String value) => value.isEmpty ? '-' : value;
    return Drawer(
      width: 520,
      backgroundColor: AdminColors.surface,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          ListTile(
            title: Text(
              customer.fullName.isEmpty ? 'Unknown' : customer.fullName,
            ),
            subtitle: Text(
              customer.isRegistered ? 'Registered Customer' : 'Guest Customer',
            ),
            trailing: const CloseButton(),
          ),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Total Orders',
                  value: customer.orderCount,
                  icon: Iconsax.shopping_bag,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: StatCard(
                  label: 'Total Spent',
                  value: customer.totalSpent,
                  icon: Iconsax.money_recive,
                  prefix: 'Rs. ',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          DetailSection(
            title: 'Contact Info',
            children: [
              DetailRow(label: 'Phone', value: or(customer.phone)),
              DetailRow(label: 'Email', value: or(customer.email)),
              DetailRow(label: 'City', value: or(customer.city)),
            ],
          ),
          const Divider(height: AppSpacing.xl),
          DetailSection(
            title: 'Order History',
            children: [
              OrderHistory(
                key: ValueKey('${customer.userId}|${customer.phone}'),
                c: Get.find<CustomersController>(),
                customer: customer,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
