import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import '../models/review_model.dart';
import '../../profile/controllers/user_controller.dart';

class ReviewController extends GetxController {
  final String productId;
  ReviewController(this.productId);

  final FirebaseFirestore _db = AppFirebase.db;
  final FirebaseAuth _auth = AppFirebase.auth;

  final reviews = <ReviewModel>[].obs;
  final isLoading = true.obs;
  final isSubmitting = false.obs;

  final avgRating = 0.0.obs;
  final totalCount = 0.obs;

  final distribution = <int, int>{}.obs;

  DocumentReference<Map<String, dynamic>> get _product =>
      _db.collection(FirestoreKeys.products).doc(productId);

  CollectionReference<Map<String, dynamic>> get _col =>
      _product.collection(FirestoreKeys.reviews);

  bool get hasUserReviewed {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return false;
    return reviews.any((r) => r.userId == uid);
  }

  @override
  void onInit() {
    super.onInit();
    fetch();
  }

  Future<bool> fetch() async {
    try {
      isLoading.value = true;
      final snapshot =
      await _col.orderBy(FirestoreKeys.createdAt, descending: true).get();
      reviews.assignAll(
        snapshot.docs.map((doc) => ReviewModel.fromSnapshot(doc)),
      );
      _recompute();
      return true;
    } catch (e) {
      debugPrint("Fetch reviews failed: $e");
      AppSnackbar.error("Could not load reviews. Pull to retry.");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void _recompute() {
    final counts = <int, int>{1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    var sum = 0;
    for (final review in reviews) {
      counts[review.rating] = (counts[review.rating] ?? 0) + 1;
      sum += review.rating;
    }
    distribution.value = counts;
    totalCount.value = reviews.length;
    avgRating.value = reviews.isEmpty
        ? 0
        : double.parse((sum / reviews.length).toStringAsFixed(1));
  }

  Future<bool> submit({required int rating, required String comment}) async {
    final user = _auth.currentUser;
    if (user == null) {
      AppSnackbar.warning("Please log in to write a review.");
      return false;
    }
    if (rating < 1 || rating > 5) return false;

    final text = comment.trim();
    if (text.isEmpty) {
      AppSnackbar.warning("Please write a few words.");
      return false;
    }
    if (hasUserReviewed) {
      AppSnackbar.warning("You have already reviewed this product.");
      return false;
    }

    final profile =
    Get.isRegistered<UserController>() ? UserController.instance.user.value : null;
    final userName = (profile?.fullName.isNotEmpty ?? false)
        ? profile!.fullName
        : (user.displayName ?? 'Customer');
    final userPic = profile?.profilePic ?? '';

    try {
      isSubmitting.value = true;

      await _col.doc(user.uid).set({
        FirestoreKeys.userId: user.uid,
        'userName': userName,
        'userPic': userPic,
        FirestoreKeys.rating: rating,
        'comment': text,
        FirestoreKeys.createdAt: FieldValue.serverTimestamp(),
      });

      final refreshed = await fetch();
      if (refreshed && totalCount.value > 0) {
        await _product.update({
          FirestoreKeys.rating: avgRating.value,
          FirestoreKeys.reviewCount: totalCount.value,
        });
      }

      AppSnackbar.success("Review posted. Thanks for the feedback!");
      return true;
    } catch (e) {
      debugPrint("Submit review failed: $e");
      AppSnackbar.error("Could not post review. Try again.");
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }
}