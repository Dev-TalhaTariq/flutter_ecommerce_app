import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/screens/full_image_screen.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class ProductDetailsImageGallery extends StatelessWidget {
  final ProductModel product;
  final RxString selectedImage;

  const ProductDetailsImageGallery({
    super.key,
    required this.product,
    required this.selectedImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface(context),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => Get.to(
              () => FullImageScreen(
                imageUrl: selectedImage.value,
                heroTag: 'prod_${product.id ?? product.title}',
              ),
            ),
            child: Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.lightSurface,
                borderRadius: AppSpacing.brLg,
              ),
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Obx(() => _imageWidget(context, selectedImage.value)),
            ),
          ),
          if (product.images.length > 1) ...[
            const SizedBox(height: AppSpacing.md),
            _thumbnails(context),
          ],
        ],
      ),
    );
  }

  Widget _imageWidget(BuildContext context, String url) {
    if (url.isEmpty) {
      return Icon(
        Icons.image_not_supported_rounded,
        size: 60,
        color: AppColors.textMuted(context),
      );
    }
    final isNetwork = url.startsWith('http://') || url.startsWith('https://');
    final image = isNetwork
        ? Image.network(
            url,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Icon(
              Icons.broken_image,
              size: 60,
              color: AppColors.textMuted(context),
            ),
          )
        : Image.asset(url, fit: BoxFit.contain);
    return Hero(tag: 'prod_${product.id ?? product.title}', child: image);
  }

  Widget _thumbnails(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: product.images.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (_, index) => Obx(() {
          final image = product.images[index];
          final isSelected = selectedImage.value == image;
          return GestureDetector(
            onTap: () => selectedImage.value = image,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 70,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.surface(context),
                borderRadius: AppSpacing.brMd,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.border(context),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: image.startsWith('http')
                  ? Image.network(
                      image,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.broken_image,
                        size: 20,
                        color: AppColors.textMuted(context),
                      ),
                    )
                  : Image.asset(image, fit: BoxFit.contain),
            ),
          );
        }),
      ),
    );
  }
}
