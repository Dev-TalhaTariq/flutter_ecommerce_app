import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/screens/reviews/reviews_screen.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class ProductDetailsOverview extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsOverview({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final inStock = product.availability == "In Stock";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: (inStock ? AppColors.success : AppColors.warning).withValues(
              alpha: 0.12,
            ),
            borderRadius: AppSpacing.brPill,
          ),
          child: Text(
            product.availability,
            style: TextStyle(
              color: inStock ? AppColors.success : AppColors.warning,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          product.title,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: AppSpacing.sm),
        _ratingRow(),
      ],
    );
  }

  Widget _ratingRow() {
    if (product.id == null) return const SizedBox.shrink();
    return GestureDetector(
      onTap: () => Get.to(() => ProductReviewsScreen(productId: product.id!)),
      child: Row(
        children: [
          ...List.generate(5, (index) {
            final rating = product.rating ?? 0;
            return Icon(
              index < rating.round()
                  ? Icons.star_rounded
                  : Icons.star_outline_rounded,
              color: AppColors.warning,
              size: 18,
            );
          }),
          const SizedBox(width: 6),
          Text(
            "${product.rating?.toStringAsFixed(1) ?? '0.0'} • ${product.reviews ?? 0} reviews",
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Iconsax.arrow_right_3, size: 14, color: AppColors.primary),
        ],
      ),
    );
  }
}
