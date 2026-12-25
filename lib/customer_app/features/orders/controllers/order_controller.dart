import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import '../models/orders_model.dart';
import '../../checkout/presentation/screens/order_placed.dart';
import '../../cart/controllers/cart_controller.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  final FirebaseFirestore _db = AppFirebase.db;
  final FirebaseAuth _auth = AppFirebase.auth;

  final isLoading = false.obs;
  final isLoadingOrders = false.obs;
  final ordersError = RxnString();
  final myOrders = <OrderModel>[].obs;

  CollectionReference<Map<String, dynamic>> get _orders =>
      _db.collection(FirestoreKeys.orders);

  Future<void> fetchMyOrders() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      myOrders.clear();
      ordersError.value = "Please log in to view your orders.";
      return;
    }

    try {
      isLoadingOrders.value = true;
      ordersError.value = null;
      final snapshot = await _orders
          .where(FirestoreKeys.userId, isEqualTo: uid)
          .get();
      final orders = snapshot.docs.map((doc) {
        final data = {
          ...doc.data(),
          'orderId': doc.data()['orderId'] ?? doc.id,
        };
        return OrderModel.fromMap(data);
      }).toList();
      orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      myOrders.assignAll(orders);
    } catch (e) {
      debugPrint("Fetch orders failed: $e");
      ordersError.value = "Could not load your orders.";
      AppSnackbar.error("Could not load your orders. Try again.");
    } finally {
      isLoadingOrders.value = false;
    }
  }

  Future<void> placeOrder({
    required String fullName,
    required String phone,
    required String address,
    required String city,
  }) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      AppSnackbar.warning("Please log in to place an order.");
      return;
    }
    if (isLoading.value) return;

    final cart = Get.find<CartController>();
    if (cart.cartItems.isEmpty) {
      AppSnackbar.warning("Your cart is empty.");
      return;
    }

    try {
      isLoading.value = true;

      final doc = _orders.doc();
      await doc.set({
        'orderId': doc.id,
        FirestoreKeys.userId: uid,
        'fullName': fullName,
        'phone': phone,
        'address': address,
        'city': city,
        'totalAmount': cart.totalAmount,
        'items': cart.cartItems.map((item) => item.toJson()).toList(),
        'deliveryStatus': 'placed',
        'fulfillmentStatus': false,
        FirestoreKeys.createdAt: FieldValue.serverTimestamp(),
      });

      cart.cartItems.clear();
      Get.offAll(() => const OrderSuccessScreen());
    } catch (e) {
      debugPrint("Place order failed: $e");
      AppSnackbar.error("Something went wrong. Please try again.");
    } finally {
      isLoading.value = false;
    }
  }
}
