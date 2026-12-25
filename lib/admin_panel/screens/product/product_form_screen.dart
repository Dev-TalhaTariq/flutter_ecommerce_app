import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/product/edit_product_controller.dart';
import '../../controller/product/product_form_controller.dart';
import '../../widgets/confirm_dialog.dart';
import '../../widgets/product/form_actions.dart';
import '../../widgets/product/form_messages.dart';
import '../../widgets/product/product_fields.dart';
import '../../widgets/product/variants_panel.dart';

class ProductFormScreen extends StatelessWidget {
  const ProductFormScreen({super.key, required this.controller});

  final ProductFormController controller;

  bool get _isEdit => controller is EditProductController;

  @override
  Widget build(BuildContext context) {
    final noun = controller.isBundleForm ? 'Bundle' : 'Product';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || controller.isLoading.value) return;
        final leave = await confirmAction(
          context,
          title: 'Leave this page?',
          message: 'Unsaved changes will be lost.',
          action: 'Leave',
        );
        if (leave && context.mounted) Navigator.pop(context);
      },
      child: Scaffold(
        backgroundColor: AdminColors.background,
        appBar: AppBar(
          backgroundColor: AdminColors.surface,
          elevation: 0.5,
          leading: const BackButton(),
          title: Text(
            _isEdit ? 'Edit $noun' : 'Create New $noun',
            style: const TextStyle(
              color: AdminColors.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
          actions: [FormActions(controller: controller, isEdit: _isEdit)],
        ),
        body: Obx(() {
          final edit = controller is EditProductController
              ? controller as EditProductController
              : null;
          if (edit != null && !edit.isProductLoaded.value) {
            if (controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: AdminColors.accent),
              );
            }
            return ProductLoadError(
              message: edit.loadError.value ?? 'Could not load this product.',
              onRetry: edit.retryLoad,
            );
          }
          if (controller.isLoading.value && controller.productSizes.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: AdminColors.accent),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final fields = ProductFields(controller: controller);
              final variants = ProductVariantsPanel(controller: controller);
              if (constraints.maxWidth < 980) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      fields,
                      const SizedBox(height: AppSpacing.lg),
                      SizedBox(height: 520, child: variants),
                    ],
                  ),
                );
              }

              return Row(
                children: [
                  SizedBox(
                    width: constraints.maxWidth * 0.67,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: fields,
                    ),
                  ),
                  const VerticalDivider(width: 1, color: AdminColors.border),
                  Expanded(child: variants),
                ],
              );
            },
          );
        }),
      ),
    );
  }
}
