import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';

class StoreController extends GetxController {
  RxList<ProductModel> allProducts = <ProductModel>[].obs;
  final RxList<ProductModel> _sourceProducts = <ProductModel>[].obs;
  final RxString searchQuery = ''.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('products')
          .get();

      final List<ProductModel> fetchedProducts = snapshot.docs
          .map((doc) {
            return ProductModel.fromSnapshot(
              doc.data() as Map<String, dynamic>,
              doc.id,
            );
          })
          .where((product) => !product.isDraft)
          .toList();
      _sourceProducts.assignAll(fetchedProducts);
      _applySearchAndSort();
    } catch (e) {
      Get.snackbar("Error", "Could not load products: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void sortProducts(String type) {
    _activeSort = type;
    _applySearchAndSort();
  }

  void searchProducts(String query) {
    searchQuery.value = query.trim();
    _applySearchAndSort();
  }

  String _activeSort = 'Newest';

  void _applySearchAndSort() {
    final query = searchQuery.value.toLowerCase();
    final filtered = _sourceProducts.where((product) {
      if (query.isEmpty) return true;
      return product.title.toLowerCase().contains(query) ||
          (product.category ?? '').toLowerCase().contains(query);
    }).toList();

    if (_activeSort == 'Name') {
      filtered.sort(
        (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
      );
    } else if (_activeSort == 'Lower Price') {
      filtered.sort((a, b) {
        final aPrice = a.price.isEmpty ? 0 : a.price.first;
        final bPrice = b.price.isEmpty ? 0 : b.price.first;
        return aPrice.compareTo(bPrice);
      });
    } else if (_activeSort == 'Higher Price') {
      filtered.sort((a, b) {
        final aPrice = a.price.isEmpty ? 0 : a.price.first;
        final bPrice = b.price.isEmpty ? 0 : b.price.first;
        return bPrice.compareTo(aPrice);
      });
    } else if (_activeSort == 'Popularity') {
      filtered.sort((a, b) => (b.reviews ?? 0).compareTo(a.reviews ?? 0));
    } else if (_activeSort == 'Sale') {
      filtered.sort((a, b) {
        final aSale = a.discount != null ? 1 : 0;
        final bSale = b.discount != null ? 1 : 0;
        return bSale.compareTo(aSale);
      });
    }
    allProducts.assignAll(filtered);
  }
}
