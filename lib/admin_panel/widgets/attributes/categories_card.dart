import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/product/attributes_controller.dart';
import '../product/form_section.dart';
import '../product/image_picker_box.dart';
import './attribute_card.dart';
import './attribute_list.dart';

class CategoriesCard extends StatelessWidget {
  const CategoriesCard({super.key, required this.c});

  final AttributeController c;

  @override
  Widget build(BuildContext context) {
    return FormSection(
      title: 'Categories',
      icon: Iconsax.category,
      child: Expanded(
        child: Column(
          children: [
            Obx(
                  () => ImagePickerBox(
                bytes: c.selectedImageBytes.value,
                onPick: c.pickImage,
                onRemove: () => c.selectedImageBytes.value = null,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AttributeInput(
              controller: c.categoryCtrl,
              hint: 'Category Name',
              onAdd: c.addCategory,
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: AttributeList(c: c, collection: 'categories', field: 'name'),
            ),
          ],
        ),
      ),
    );
  }
}
