import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../shared/core/firebase/app_firebase.dart';
import '../../../shared/core/product_category.dart';

class ManageProductsController extends GetxController {
  final FirebaseFirestore _db = AppFirebase.db;

  final selectedTab = "Products".obs;
  final searchQuery = "".obs;
  final selectedCategory = "All".obs;
  final isFeaturedFilter = false.obs;
  final sortBy = "date".obs;

  final categories = <String>["All"].obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  Future<void> fetchCategories() async {
    try {
      final snap = await _db.collection('categories').get();
      categories.assignAll({
        "All",
        ...snap.docs
            .map((d) => '${d.data()['name'] ?? ''}'.trim())
            .where(ProductCategory.isSelectable),
      });
    } catch (e) {
      debugPrint("Error fetching categories: $e");
    }
  }

  Future<void> toggleFeatured(String docId, bool currentStatus) async {
    try {
      await _db.collection('products').doc(docId).update({
        'isFeatured': !currentStatus,
      });
    } catch (e) {
      Get.snackbar("Error", "Could not update featured status");
    }
  }

  Future<void> deleteProduct(String docId) async {
    try {
      await _db.collection('products').doc(docId).delete();
      Get.snackbar('Deleted', 'Product removed successfully');
    } catch (e) {
      debugPrint('Delete failed: $e');
      Get.snackbar('Error', 'Could not delete the product.');
    }
  }
}
