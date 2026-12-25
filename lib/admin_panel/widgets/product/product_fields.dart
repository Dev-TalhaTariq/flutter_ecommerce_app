import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import '../../controller/product/product_form_controller.dart';
import './form_section.dart';
import './additional_images.dart';
import './form_categorization.dart';
import './form_toggles.dart';
import './form_messages.dart';

class ProductFields extends StatelessWidget {
  const ProductFields({super.key, required this.controller});

  final ProductFormController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() {
          final message = controller.dropdownError.value;
          if (message == null) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: DropdownErrorBanner(
              message: message,
              onRetry: controller.retryDropdownData,
              isLoading: controller.isLoading.value,
            ),
          );
        }),
        ProductFormToggles(controller: controller),
        const SizedBox(height: AppSpacing.xl),
        if (controller.isBundleForm) ...[
          FormSection(
            title: 'Bundle Details',
            icon: Iconsax.box,
            child: const Text(
              'Add the bundle description and included items.',
              style: TextStyle(fontSize: 13, color: AdminColors.textSecondary),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
        FormSection(
          title: 'General Information',
          icon: Iconsax.info_circle,
          child: Column(
            children: [
              _field(controller, controller.titleCtrl, 'Product Title'),
              const SizedBox(height: AppSpacing.md),
              _field(
                controller,
                controller.descCtrl,
                'Detailed Description',
                lines: 6,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        FormSection(
          title: 'Product Details',
          icon: Iconsax.document_text,
          child: Column(
            children: [
              _field(controller, controller.usesCtrl, 'How to Use', lines: 3),
              const SizedBox(height: AppSpacing.md),
              _field(
                controller,
                controller.ingredientsCtrl,
                'Ingredients / Materials',
                lines: 3,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        ProductAdditionalImages(controller: controller),
        const SizedBox(height: AppSpacing.xl),
        ProductFormCategorization(controller: controller),
      ],
    );
  }

  Widget _field(
      ProductFormController form,
      TextEditingController textController,
      String label, {
        int lines = 1,
      }) {
    return TextField(
      controller: textController,
      maxLines: lines,
      textInputAction: lines == 1
          ? TextInputAction.next
          : TextInputAction.newline,
      onChanged: (_) => form.onFormChanged(),
      decoration: InputDecoration(
        labelText: label,
        alignLabelWithHint: lines > 1,
      ),
    );
  }
}
