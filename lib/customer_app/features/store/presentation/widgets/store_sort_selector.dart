import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/store/controllers/store_controller.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';

class StoreSortSelector extends StatelessWidget {
  final StoreController controller;

  const StoreSortSelector({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        isDense: true,
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          hintText: 'Sort by',
          filled: false,
          hintStyle: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: Colors.grey),
          prefixIcon: const Icon(
            Iconsax.sort,
            color: AppColors.primary,
            size: 20,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
        dropdownColor: Colors.white,
        borderRadius: BorderRadius.circular(15),
        items:
            [
                  'Name',
                  'Higher Price',
                  'Lower Price',
                  'Sale',
                  'Newest',
                  'Popularity',
                ]
                .map(
                  (option) => DropdownMenuItem(
                    value: option,
                    child: Text(
                      option,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                )
                .toList(),
        onChanged: (value) {
          if (value != null) controller.sortProducts(value);
        },
      ),
    );
  }
}
