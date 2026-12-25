import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/product/attributes_controller.dart';
import '../product/form_section.dart';
import './attribute_list.dart';

class AttributeCard extends StatelessWidget {
  const AttributeCard({
    super.key,
    required this.c,
    required this.title,
    required this.icon,
    required this.input,
    required this.collection,
    required this.field,
  });

  final AttributeController c;
  final String title;
  final IconData icon;
  final TextEditingController input;
  final String collection;
  final String field;

  @override
  Widget build(BuildContext context) {
    return FormSection(
      title: title,
      icon: icon,
      child: Expanded(
        child: Column(
          children: [
            AttributeInput(
              controller: input,
              hint: 'Add $title',
              onAdd: () => c.addSimpleAttribute(collection, field, input),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: AttributeList(c: c, collection: collection, field: field),
            ),
          ],
        ),
      ),
    );
  }
}

class AttributeInput extends StatelessWidget {
  const AttributeInput({
    super.key,
    required this.controller,
    required this.hint,
    required this.onAdd,
  });

  final TextEditingController controller;
  final String hint;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onSubmitted: (_) => onAdd(),
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: IconButton(
          icon: const Icon(Iconsax.add_circle),
          onPressed: onAdd,
        ),
      ),
    );
  }
}
