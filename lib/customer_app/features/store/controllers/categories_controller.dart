import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../../shared/core/product_category.dart';

class CategoryController extends GetxController {
  final categoriesList = <String>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      final snapshot = await FirebaseFirestore.instance
          .collection('categories')
          .get();
      categoriesList.assignAll(
        snapshot.docs
            .map((d) => d['name'].toString().trim())
            .where(ProductCategory.isSelectable)
            .toList(),
      );
    } catch (e) {

    } finally {
      isLoading.value = false;
    }
  }
}
