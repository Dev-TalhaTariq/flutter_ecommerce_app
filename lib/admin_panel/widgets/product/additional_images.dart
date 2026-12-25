import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/product/product_form_controller.dart';
import './form_section.dart';
import './image_picker_box.dart';

class ProductAdditionalImages extends StatelessWidget {
  const ProductAdditionalImages({super.key, required this.controller});

  final ProductFormController controller;

  @override
  Widget build(BuildContext context) {
    return FormSection(
      title: 'Additional Images',
      icon: Iconsax.gallery,
      child: Obx(
            () => Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            ...List.generate(controller.additionalImageUrls.length, (index) {
              return ImagePickerBox(
                bytes: controller.additionalImageBytes[index],
                networkUrl: controller.additionalImageUrls[index],
                onPick: () => controller.replaceAdditionalImage(index),
                onRemove: () => controller.removeAdditionalImage(index),
              );
            }),
            ImagePickerBox(onPick: controller.pickAdditionalImage),
          ],
        ),
      ),
    );
  }
}
