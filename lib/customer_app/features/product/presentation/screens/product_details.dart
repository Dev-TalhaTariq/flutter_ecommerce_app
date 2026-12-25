import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/core/theme/app_snackbar.dart';
import 'package:new_ecommerce_app/customer_app/core/utils/size_helper.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/models/cart_item_model.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/favorite_icon.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_details/product_details_bottom_bar.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_details/product_details_content.dart';
import 'package:new_ecommerce_app/customer_app/features/product/presentation/widgets/product_details/product_details_image_gallery.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';

class ProductDetails extends StatefulWidget {
  final ProductModel product;

  const ProductDetails({super.key, required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  late final RxInt selectedVariant;
  late final RxString selectedImage;

  ProductModel get p => widget.product;

  bool get _hasSizes => !p.isBundle && p.size.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (!Get.isRegistered<CartController>()) {
      Get.put(CartController());
    }

    final defaultIdx = _hasSizes ? SizeHelper.smallestIndex(p.size) : -1;
    selectedVariant = defaultIdx.obs;
    selectedImage = (p.images.isNotEmpty ? p.images.first : '').obs;
  }

  int? get _currentPriceForSelection {
    if (p.price.isEmpty) return null;
    final index = selectedVariant.value;
    if (index >= 0 && index < p.price.length) return p.price[index];
    return p.price.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      body: CustomScrollView(
        slivers: [
          _appBar(),
          SliverToBoxAdapter(
            child: ProductDetailsImageGallery(
              product: p,
              selectedImage: selectedImage,
            ),
          ),
          SliverToBoxAdapter(
            child: ProductDetailsContent(
              product: p,
              selectedVariant: selectedVariant,
            ),
          ),
        ],
      ),
      bottomNavigationBar: ProductDetailsBottomBar(
        onAddToCart: _handleAddToCart,
      ),
    );
  }

  SliverAppBar _appBar() {
    return SliverAppBar(
      pinned: true,
      backgroundColor: AppColors.bg(context),
      foregroundColor: AppColors.textPrimary(context),
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: CircleAvatar(
          backgroundColor: AppColors.surface(context).withValues(alpha: 0.9),
          child: IconButton(
            icon: const Icon(Iconsax.arrow_left_2, size: 20),
            color: AppColors.textPrimary(context),
            onPressed: () => Get.back(),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
          child: FavouriteIcon(item: p, size: 22),
        ),
      ],
    );
  }

  void _handleAddToCart() {
    if (_hasSizes && selectedVariant.value < 0) {
      AppSnackbar.warning("Please select a size before adding to cart.");
      return;
    }
    if (p.availability != "In Stock") {
      AppSnackbar.warning("This product is currently unavailable.");
      return;
    }

    final cart = Get.find<CartController>();
    final price = _currentPriceForSelection ?? 0;
    final selectedSize = (_hasSizes && selectedVariant.value >= 0)
        ? p.size[selectedVariant.value]
        : '';

    cart.addToCart(
      CartItemModel(
        productId: p.id ?? '',
        title: p.title,
        image: selectedImage.value,
        size: selectedSize,
        quantity: cart.tempQty.value,
        price: price,
        discount: p.discount,
        isBundle: p.isBundle,
      ),
    );
    AppSnackbar.success("Added to cart!");
  }
}
