import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/core/utils/price_helper.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class ProductDetailsPurchaseOptions extends StatelessWidget {
  final ProductModel product;
  final RxInt selectedVariant;

  const ProductDetailsPurchaseOptions({
    super.key,
    required this.product,
    required this.selectedVariant,
  });

  bool get _hasSizes => !product.isBundle && product.size.isNotEmpty;

  int? get _currentPriceForSelection {
    if (product.price.isEmpty) return null;
    final index = selectedVariant.value;
    if (index >= 0 && index < product.price.length) {
      return product.price[index];
    }
    return product.price.first;
  }

  int? get _oldPriceForSelection {
    final list = product.oldPrice;
    if (list == null || list.isEmpty) return null;
    final index = selectedVariant.value;
    int? raw;
    if (index >= 0 && index < list.length) {
      raw = list[index];
    } else if (list.isNotEmpty) {
      raw = list.first;
    }
    final current = _currentPriceForSelection;
    if (raw == null || raw <= 0) return null;
    if (current != null && raw <= current) return null;
    return raw;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _priceRow(context),
        if (_hasSizes) ...[
          const SizedBox(height: AppSpacing.xl),
          Text(
            "Sizes",
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: AppSpacing.sm),
          _sizeSelector(context),
        ],
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Widget _priceRow(BuildContext context) {
    return Obx(() {
      final currentPrice = _currentPriceForSelection;
      final oldPrice = _oldPriceForSelection;
      final discount = PriceHelper.discountLabel(product);

      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            currentPrice == null ? "N/A" : "Rs $currentPrice",
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 10),
          if (oldPrice != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                "Rs $oldPrice",
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.textMuted(context),
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ),
          if (discount != null) ...[
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: AppSpacing.brSm,
                ),
                child: Text(
                  discount,
                  style: const TextStyle(
                    color: AppColors.textOnPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ],
      );
    });
  }

  Widget _sizeSelector(BuildContext context) {
    return Obx(
      () => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: List.generate(product.size.length, (index) {
          final isSelected = selectedVariant.value == index;
          return GestureDetector(
            onTap: () => selectedVariant.value = index,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.surface(context),
                borderRadius: AppSpacing.brMd,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.border(context),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isSelected)
                    const Padding(
                      padding: EdgeInsets.only(right: 6),
                      child: Icon(
                        Icons.check,
                        size: 16,
                        color: AppColors.textOnPrimary,
                      ),
                    ),
                  Text(
                    product.size[index],
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.textOnPrimary
                          : AppColors.textPrimary(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
