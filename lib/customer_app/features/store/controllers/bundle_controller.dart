import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../product/models/product_model.dart';

class BundleController extends GetxController {
  final RxList<ProductModel> bundleList = <ProductModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBundles();
  }

  Future<void> fetchBundles() async {
    try {
      isLoading(true);
      errorMessage('');

      final snapshot = await FirebaseFirestore.instance
          .collection('products')
          .where('isBundle', isEqualTo: true)
          .get();

      final parsed = snapshot.docs
          .map((doc) {
            try {
              return ProductModel.fromSnapshot(doc.data(), doc.id);
            } catch (_) {
              return null;
            }
          })
          .whereType<ProductModel>()
          .where((product) => !product.isDraft)
          .toList();

      bundleList.assignAll(parsed);
    } catch (e) {
      errorMessage('Failed to load bundles. Please try again.');
    } finally {
      isLoading(false);
    }
  }
}
