import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_snackbar.dart';
import '../../product/models/product_model.dart';

class HomeController extends GetxController {
  static const int kFeaturedLimit = 12;
  static const int kBundlesLimit = 6;
  static const int kMoreLimit = 6;

  final featuredProducts = <ProductModel>[].obs;
  final bundleProducts = <ProductModel>[].obs;
  final moreProducts = <ProductModel>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAll();
  }

  Future<void> fetchAll() async {
    try {
      isLoading.value = true;
      final snapshot = await FirebaseFirestore.instance
          .collection('products')
          .get();

      final all = snapshot.docs
          .map((d) => ProductModel.fromSnapshot(d.data(), d.id))
          .where((product) => !product.isDraft)
          .toList();

      featuredProducts.assignAll(
        all.where((p) => p.isFeatured == true).take(kFeaturedLimit).toList(),
      );
      bundleProducts.assignAll(
        all.where((p) => p.isBundle == true).take(kBundlesLimit).toList(),
      );
      moreProducts.assignAll(
        all
            .where((p) => p.isFeatured != true && p.isBundle != true)
            .take(kMoreLimit)
            .toList(),
      );
    } catch (e) {
      AppSnackbar.error("Could not load home. Pull to refresh.");
    } finally {
      isLoading.value = false;
    }
  }
}
