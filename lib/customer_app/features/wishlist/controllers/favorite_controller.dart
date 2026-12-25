import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import '../../product/models/product_model.dart';

class FavouriteController extends GetxController {
  static FavouriteController get instance => Get.find();

  final _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = AppFirebase.auth;

  final favouriteItems = <ProductModel>[].obs;
  final isLoading = false.obs;

  StreamSubscription? _authSub;

  @override
  void onInit() {
    super.onInit();
    _authSub = _auth.authStateChanges().listen((user) {
      if (user == null) {
        favouriteItems.clear();
      } else {
        loadFavourites();
      }
    });
  }

  @override
  void onClose() {
    _authSub?.cancel();
    super.onClose();
  }

  CollectionReference<Map<String, dynamic>>? get _col {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('Users').doc(uid).collection('Wishlist');
  }

  Future<void> loadFavourites() async {
    final col = _col;
    if (col == null) return;
    try {
      isLoading.value = true;
      final snap = await col.orderBy('addedAt', descending: true).get();
      favouriteItems.value = snap.docs
          .map((d) => ProductModel.fromSnapshot(d.data(), d.id))
          .toList();
    } catch (_) {} finally {
      isLoading.value = false;
    }
  }

  bool isFavourite(String? id) {
    if (id == null || id.isEmpty) return false;
    return favouriteItems.any((p) => p.id == id);
  }


  Future<void> toggleFavourite(ProductModel item) async {
    final col = _col;
    if (col == null) {
      AppSnackbar.warning("Please log in to save favourites.");
      return;
    }
    if (item.id == null || item.id!.isEmpty) return;

    final ref = col.doc(item.id);
    final wasFav = isFavourite(item.id);

    if (wasFav) {

      favouriteItems.removeWhere((p) => p.id == item.id);
      try {
        await ref.delete();
      } catch (_) {
        favouriteItems.add(item);
        AppSnackbar.error("Could not update wishlist.");
      }
    } else {

      favouriteItems.insert(0, item);
      try {
        await ref.set({
          ...item.toJson(),
          'addedAt': FieldValue.serverTimestamp(),
        });
      } catch (_) {
        favouriteItems.removeWhere((p) => p.id == item.id);
        AppSnackbar.error("Could not update wishlist.");
      }
    }
  }

  Future<void> clearAll() async {
    final col = _col;
    if (col == null) return;
    final backup = List<ProductModel>.from(favouriteItems);
    favouriteItems.clear();
    try {
      final snap = await col.get();
      final batch = _db.batch();
      for (final doc in snap.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
      AppSnackbar.success("Wishlist cleared.");
    } catch (_) {
      favouriteItems.value = backup;
      AppSnackbar.error("Could not clear wishlist.");
    }
  }
}