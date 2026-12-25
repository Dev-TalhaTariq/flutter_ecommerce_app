import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class ProductDetailsInformation extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsInformation({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((product.description ?? '').isNotEmpty) ...[
          _sectionTitle(context, "Description"),
          Text(
            product.description!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary(context),
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        if ((product.howToUse ?? '').isNotEmpty) ...[
          _sectionTitle(context, "How to Use"),
          Text(
            product.howToUse!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary(context),
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        if ((product.ingredients ?? '').isNotEmpty) ...[
          _sectionTitle(context, "Ingredients"),
          Text(
            product.ingredients!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary(context),
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
