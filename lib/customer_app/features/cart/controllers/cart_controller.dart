import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import '../models/cart_item_model.dart';

class CartController extends GetxController {
  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final RxInt tempQty = 1.obs;

  final FirebaseFirestore _db = AppFirebase.db;
  final FirebaseAuth _auth = AppFirebase.auth;

  StreamSubscription<User?>? _authSub;
  StreamSubscription<List<CartItemModel>>? _cartSub;
  Future<void> _writeQueue = Future<void>.value();
  String? _activeUid;
  bool _isRestoring = false;
  bool _isReadyForUser = false;
  bool _persistenceErrorShown = false;

  @override
  void onInit() {
    super.onInit();
    _cartSub = cartItems.listen((_) {
      if (!_isRestoring) _scheduleSave();
    });
    _authSub = _auth.authStateChanges().listen(_handleAuthChange);
  }

  @override
  void onClose() {
    _authSub?.cancel();
    _cartSub?.cancel();
    super.onClose();
  }

  void _handleAuthChange(User? user) {
    final uid = user?.uid;
    if (_activeUid == uid) return;

    _activeUid = uid;
    _isReadyForUser = false;
    if (uid == null) {
      _isRestoring = true;
      cartItems.clear();
      _isRestoring = false;
      return;
    }

    unawaited(_restoreCart(uid));
  }

  Future<void> _restoreCart(String uid) async {
    try {
      final snapshot = await _cartCollection(uid).get();
      if (_activeUid != uid) return;

      final localItems = cartItems
          .map((item) => CartItemModel.fromJson(item.toJson()))
          .toList();
      final savedItems = snapshot.docs
          .map((doc) => CartItemModel.fromJson(doc.data()))
          .toList();
      final mergedItems = _mergeItems(savedItems, localItems);

      _isRestoring = true;
      cartItems.assignAll(mergedItems);
      _isRestoring = false;
      _isReadyForUser = true;

      if (localItems.isNotEmpty) _scheduleSave();
    } catch (error, stackTrace) {
      _isRestoring = false;
      debugPrint("Restore cart failed: $error\n$stackTrace");
      if (_activeUid == uid) {
        AppSnackbar.error("Could not load your saved cart.");
      }
    }
  }

  List<CartItemModel> _mergeItems(
    List<CartItemModel> savedItems,
    List<CartItemModel> localItems,
  ) {
    final itemsByKey = <String, CartItemModel>{};
    for (final item in savedItems) {
      final key = _itemKey(item);
      final existing = itemsByKey[key];
      if (existing == null) {
        itemsByKey[key] = CartItemModel.fromJson(item.toJson());
      } else {
        existing.quantity += item.quantity;
      }
    }
    for (final item in localItems) {
      final key = _itemKey(item);
      final existing = itemsByKey[key];
      if (existing == null) {
        itemsByKey[key] = CartItemModel.fromJson(item.toJson());
      } else {
        existing.quantity += item.quantity;
      }
    }
    return itemsByKey.values.toList();
  }

  CollectionReference<Map<String, dynamic>> _cartCollection(String uid) => _db
      .collection(FirestoreKeys.users)
      .doc(uid)
      .collection(FirestoreKeys.cart);

  String _itemKey(CartItemModel item) =>
      jsonEncode([item.productId, item.size]);

  String _documentId(CartItemModel item) =>
      base64Url.encode(utf8.encode(_itemKey(item)));

  void _scheduleSave() {
    final uid = _activeUid;
    if (uid == null || !_isReadyForUser) return;

    final items = cartItems
        .map((item) => CartItemModel.fromJson(item.toJson()))
        .toList(growable: false);
    _writeQueue = _writeQueue.then((_) => _saveCart(uid, items));
  }

  Future<void> _saveCart(String uid, List<CartItemModel> items) async {
    try {
      final collection = _cartCollection(uid);
      final existing = await collection.get();
      final desiredIds = items.map(_documentId).toSet();
      final batch = _db.batch();

      for (final doc in existing.docs) {
        if (!desiredIds.contains(doc.id)) batch.delete(doc.reference);
      }
      for (final item in items) {
        batch.set(collection.doc(_documentId(item)), item.toJson());
      }
      await batch.commit();
      _persistenceErrorShown = false;
    } catch (error, stackTrace) {
      debugPrint("Save cart failed: $error\n$stackTrace");
      if (!_persistenceErrorShown && _activeUid == uid) {
        _persistenceErrorShown = true;
        AppSnackbar.error("Could not save your cart. Please try again.");
      }
    }
  }

  void resetTempQty() => tempQty.value = 1;
  void incrementTempQty() => tempQty.value++;
  void decrementTempQty() {
    if (tempQty.value > 1) tempQty.value--;
  }

  void addToCart(CartItemModel selectedItem) {
    final index = cartItems.indexWhere(
      (item) =>
          item.productId == selectedItem.productId &&
          item.size == selectedItem.size,
    );

    if (index >= 0) {
      cartItems[index].quantity += selectedItem.quantity;
      cartItems.refresh();
    } else {
      cartItems.add(selectedItem);
    }

    resetTempQty();
  }

  void updateQuantity(int index, bool isAdd) {
    if (isAdd) {
      cartItems[index].quantity++;
    } else if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
    }
    cartItems.refresh();
  }

  void removeItem(int index) {
    cartItems.removeAt(index);
  }

  int get subtotal =>
      cartItems.fold(0, (total, item) => total + (item.price * item.quantity));

  int get itemCount =>
      cartItems.fold(0, (total, item) => total + item.quantity);

  int get deliveryFee {
    if (subtotal == 0 || subtotal > 2000) return 0;
    return 180;
  }

  int get totalAmount => subtotal + deliveryFee;
}
