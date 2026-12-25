import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/favorite_icon.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/models/cart_item_model.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';

import '../../../../core/theme/app_snackbar.dart';
import '../../../../core/utils/price_helper.dart';

class BundleProductCard extends StatelessWidget {
  final ProductModel item;
  final VoidCallback? onTap;

  const BundleProductCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    final image = item.images.isNotEmpty ? item.images.first : '';
    final discount = PriceHelper.discountLabel(item);
    final oldPrice = PriceHelper.oldRs(item);

    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          width: 300,
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: AppColors.surface(context),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: AppColors.border(context)),
            boxShadow: AppColors.cardShadow(
              Theme.of(context).brightness == Brightness.dark,
            ),
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _imageSection(context, image, discount),
                  _detailsSection(context, image, oldPrice),
                ],
              ),
              Positioned(
                top: 14,
                right: 14,
                child: FavouriteIcon(item: item, size: 28),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imageSection(BuildContext context, String image, String? discount) {
    final isNetworkImage =
        image.startsWith('http://') || image.startsWith('https://');
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      child: Stack(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: AppColors.lightSurface,
            child: image.isNotEmpty
                ? isNetworkImage
                      ? Image.network(
                          image,
                          fit: BoxFit.cover,
                          loadingBuilder: (_, child, progress) {
                            return progress == null
                                ? child
                                : Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.primary.withValues(
                                        alpha: 0.4,
                                      ),
                                    ),
                                  );
                          },
                          errorBuilder: (_, _, _) => _error(context),
                        )
                      : Image.asset(
                          image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => _error(context),
                        )
                : _error(context),
          ),
          if (discount != null)
            Positioned(top: 12, left: 0, child: _discountBadge(discount)),
        ],
      ),
    );
  }

  Widget _detailsSection(BuildContext context, String image, String? oldPrice) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              "BUNDLE SET",
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.title,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.bold, height: 1.35),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      PriceHelper.currentRs(item),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primary,
                      ),
                    ),
                    if (oldPrice != null)
                      Text(
                        oldPrice,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted(context),
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
              ),
              _addButton(context, image),
            ],
          ),
        ],
      ),
    );
  }

  Widget _addButton(BuildContext context, String image) {
    return ElevatedButton.icon(
      onPressed: () {
        final cart = Get.find<CartController>();
        cart.addToCart(
          CartItemModel(
            productId: item.id ?? '',
            title: item.title,
            image: image,
            size: '',
            quantity: cart.tempQty.value,
            price: item.price.isNotEmpty ? item.price.first : 0,
            discount: item.discount,
            isBundle: true,
          ),
        );
        AppSnackbar.success('Bundle added to cart!');
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        elevation: 0,
      ),
      icon: const Icon(
        Icons.add_shopping_cart_rounded,
        size: 18,
        color: AppColors.textOnPrimary,
      ),
      label: const Text(
        'Add',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textOnPrimary,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _discountBadge(String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: const BoxDecoration(
      color: AppColors.accent,
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(10),
        bottomRight: Radius.circular(10),
      ),
    ),
    child: Text(
      label,
      style: const TextStyle(
        color: AppColors.textOnPrimary,
        fontSize: 11,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.4,
      ),
    ),
  );

  Widget _error(BuildContext context) => Container(
    color: AppColors.surfaceAlt(context),
    child: Icon(
      Icons.image_not_supported_rounded,
      color: AppColors.textMuted(context),
      size: 40,
    ),
  );
}
