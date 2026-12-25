import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../models/product_model.dart';

enum FilterMode { category, healthConcern }

class ProductFilterController extends GetxController {
  final FilterMode mode;
  final String categoryName;
  final String displayTitle;

  ProductFilterController({
    required this.mode,
    required this.categoryName,
    required this.displayTitle,
  });

  final products = <ProductModel>[].obs;
  final bundles = <ProductModel>[].obs;
  final isLoading = true.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    fetch();
  }

  Future<void> fetch() async {
    try {
      isLoading.value = true;
      error.value = null;

      final snap = await FirebaseFirestore.instance
          .collection('products')
          .where('category', isEqualTo: categoryName)
          .get();

      final all = snap.docs
          .map((d) => ProductModel.fromSnapshot(d.data(), d.id))
          .where((product) => !product.isDraft)
          .toList();

      bundles.assignAll(all.where((p) => p.isBundle == true).toList());
      products.assignAll(all.where((p) => p.isBundle != true).toList());
    } catch (e) {
      error.value = "Could not load products. Pull to retry.";
    } finally {
      isLoading.value = false;
    }
  }

  bool get isEmpty => products.isEmpty && bundles.isEmpty;
}
