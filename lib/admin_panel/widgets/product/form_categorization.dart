import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/product/product_form_controller.dart';
import './labeled_dropdown.dart';

class ProductFormCategorization extends StatelessWidget {
  const ProductFormCategorization({super.key, required this.controller});

  final ProductFormController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Obx(
                () => LabeledDropdown(
              label: 'Category',
              value: controller.selectedCategory.value,
              items: controller.categoriesList,
              onChanged: (value) {
                controller.selectedCategory.value =
                    value ?? controller.selectedCategory.value;
                controller.onFormChanged();
              },
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: Obx(
                () => LabeledDropdown(
              label: 'Availability',
              value: controller.selectedAvailability.value,
              items: controller.availabilityList,
              onChanged: (value) {
                controller.selectedAvailability.value =
                    value ?? controller.selectedAvailability.value;
                controller.onFormChanged();
              },
            ),
          ),
        ),
      ],
    );
  }
}
