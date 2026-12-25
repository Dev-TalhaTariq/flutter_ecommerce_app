import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../controllers/address_controller.dart';
import '../../models/address_model.dart';
import '../widgets/address_card.dart';
import '../widgets/address_form_sheet.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressController());

    return Scaffold(
      appBar: AppBar(title: const Text("Delivery Addresses")),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => AddressFormSheet.open(),
        backgroundColor: AppColors.primary,
        icon: const Icon(Iconsax.add, color: AppColors.textOnPrimary),
        label: const Text(
          "Add New",
          style: TextStyle(color: AppColors.textOnPrimary),
        ),
      ),
      body: Obx(() {
        final addresses = controller.addresses;

        if (controller.isLoading.value && addresses.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        if (addresses.isEmpty) return const _EmptyState();

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            100,
          ),
          itemCount: addresses.length,
          itemBuilder: (context, index) {
            final address = addresses[index];
            return AddressCard(
              address: address,
              onEdit: () => AddressFormSheet.open(existing: address),
              onDelete: () => _confirmDelete(controller, address),
              onSetDefault: () => controller.setDefault(address.id),
            );
          },
        );
      }),
    );
  }

  Future<void> _confirmDelete(
      AddressController controller,
      AddressModel address,
      ) async {
    final confirmed = await AppDialogs.confirm(
      title: "Delete Address",
      message: "Are you sure you want to remove this address?",
      confirmLabel: "Delete",
      danger: true,
    );
    if (confirmed) await controller.deleteAddress(address.id);
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = AppColors.textMuted(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Iconsax.location, size: 64, color: muted),
          const SizedBox(height: AppSpacing.md),
          Text("No saved addresses", style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            "Add an address to speed up checkout.",
            style: textTheme.bodyMedium?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}