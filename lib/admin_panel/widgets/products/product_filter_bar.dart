import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../controller/product/manage_products_controller.dart';
import '../shared/app_search_field.dart';

class ProductFilterBar extends StatelessWidget {
  const ProductFilterBar({super.key, required this.c});

  final ManageProductsController c;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: AppSearchField(
              hint: 'Search products...',
              onChanged: (v) => c.searchQuery.value = v,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Obx(
                () => DropdownButton<String>(
              value: c.categories.contains(c.selectedCategory.value)
                  ? c.selectedCategory.value
                  : 'All',
              items: [
                for (final cat in {'All', ...c.categories})
                  DropdownMenuItem(value: cat, child: Text(cat)),
              ],
              onChanged: (v) => c.selectedCategory.value = v ?? 'All',
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Obx(
                () => FilterChip(
              label: const Text('Featured'),
              selected: c.isFeaturedFilter.value,
              onSelected: (v) => c.isFeaturedFilter.value = v,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Obx(
                () => FilterChip(
              label: const Text('Sort A-Z'),
              selected: c.sortBy.value == 'name',
              onSelected: (v) => c.sortBy.value = v ? 'name' : 'newest',
            ),
          ),
        ],
      ),
    );
  }
}
