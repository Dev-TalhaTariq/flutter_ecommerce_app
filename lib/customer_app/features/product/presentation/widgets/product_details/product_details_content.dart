import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

import 'product_details_information.dart';
import 'product_details_overview.dart';
import 'product_details_purchase_options.dart';

class ProductDetailsContent extends StatelessWidget {
  final ProductModel product;
  final RxInt selectedVariant;

  const ProductDetailsContent({
    super.key,
    required this.product,
    required this.selectedVariant,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      margin: const EdgeInsets.only(top: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductDetailsOverview(product: product),
          const SizedBox(height: AppSpacing.lg),
          ProductDetailsPurchaseOptions(
            product: product,
            selectedVariant: selectedVariant,
          ),
          ProductDetailsInformation(product: product),
        ],
      ),
    );
  }
}
