import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/favorite_icon.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';

import '../../../../../shared/constants/app_colors.dart';
import '../../../../core/utils/price_helper.dart';

class ProductCard extends StatelessWidget {
  final ProductModel item;
  final VoidCallback? onTap;
  final double cardWidth;
  final bool isBundleCard;

  const ProductCard({
    super.key,
    required this.item,
    this.onTap,
    this.cardWidth = 190,
    this.isBundleCard = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = isBundleCard ? 320.0 : cardWidth;
    final image = item.images.isNotEmpty ? item.images.first : "";
    final discount = PriceHelper.discountLabel(item);
    final oldPrice = PriceHelper.oldRs(item);

    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          width: width,
          constraints: BoxConstraints(minHeight: isBundleCard ? 140 : 250),
          decoration: BoxDecoration(
            color: AppColors.surface(context),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border(context)),
            boxShadow: AppColors.cardShadow(
              Theme.of(context).brightness == Brightness.dark,
            ),
          ),
          child: isBundleCard
              ? Row(
                  children: [
                    _image(context, image, discount),
                    Expanded(child: _details(context, oldPrice)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _image(context, image, discount),
                    _details(context, oldPrice),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _image(BuildContext context, String image, String? discount) {
    final isNetworkImage =
        image.startsWith('http://') || image.startsWith('https://');
    return Stack(
      children: [
        Hero(
          tag: 'prod_${item.id ?? item.title}',
          child: ClipRRect(
            borderRadius: isBundleCard
                ? const BorderRadius.horizontal(left: Radius.circular(20))
                : const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              height: isBundleCard ? 150 : 180,
              width: isBundleCard ? 130 : double.infinity,
              color: AppColors.lightSurface,
              padding: const EdgeInsets.all(10),
              child: image.isNotEmpty
                  ? isNetworkImage
                        ? Image.network(
                            image,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => _errorIcon(context),
                          )
                        : Image.asset(
                            image,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => _errorIcon(context),
                          )
                  : _errorIcon(context),
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: FavouriteIcon(item: item, size: isBundleCard ? 20 : 24),
        ),
        if (discount != null)
          Positioned(top: 12, left: 0, child: _discountBadge(discount)),
      ],
    );
  }

  Widget _details(BuildContext context, String? oldPrice) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (item.isBundle)
                _typeBadge("BUNDLE", AppColors.primary)
              else if (item.size.isNotEmpty)
                _typeBadge(
                  "SIZES: ${item.size.length}",
                  AppColors.textSecondary(context),
                ),
              const Spacer(),
              _ratingBadge(),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            item.title,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.bold, height: 1.2),
            maxLines: isBundleCard ? 1 : 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              Text(
                PriceHelper.currentRs(item),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 6),
              if (oldPrice != null)
                Text(
                  oldPrice,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted(context),
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _discountBadge(String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: const BoxDecoration(
      color: AppColors.accent,
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(8),
        bottomRight: Radius.circular(8),
      ),
    ),
    child: Text(
      label,
      style: const TextStyle(
        color: AppColors.textOnPrimary,
        fontSize: 9,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  Widget _ratingBadge() {
    final rating = item.rating;
    return Row(
      children: [
        const Icon(Icons.star_rounded, color: AppColors.warning, size: 16),
        Text(
          rating != null && rating > 0 ? " ${rating.toStringAsFixed(1)}" : " —",
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _errorIcon(BuildContext context) => Container(
    color: AppColors.surfaceAlt(context),
    child: Icon(
      Icons.image_not_supported_rounded,
      color: AppColors.textMuted(context),
      size: 30,
    ),
  );

  Widget _typeBadge(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: color,
        fontSize: 8,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.5,
      ),
    ),
  );
}
