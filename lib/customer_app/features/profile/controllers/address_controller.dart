import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import '../models/address_model.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();

  final FirebaseFirestore _db = AppFirebase.db;
  final FirebaseAuth _auth = AppFirebase.auth;

  final addresses = <AddressModel>[].obs;
  final isLoading = false.obs;
  final isSaving = false.obs;

  CollectionReference<Map<String, dynamic>>? get _col {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db
        .collection(FirestoreKeys.users)
        .doc(uid)
        .collection(FirestoreKeys.addresses);
  }

  AddressModel? get defaultAddress =>
      addresses.firstWhereOrNull((a) => a.isDefault) ?? addresses.firstOrNull;

  @override
  void onInit() {
    super.onInit();
    fetchAddresses();
  }

  Future<void> fetchAddresses() async {
    final col = _col;
    if (col == null) return;

    try {
      isLoading.value = true;
      final snapshot =
      await col.orderBy(FirestoreKeys.createdAt, descending: true).get();
      addresses.assignAll(
        snapshot.docs.map((doc) => AddressModel.fromSnapshot(doc)),
      );
    } catch (e) {
      debugPrint("Fetch addresses failed: $e");
      AppSnackbar.error("Could not load addresses.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addAddress(AddressModel address) async {
    final col = _col;
    if (col == null || isSaving.value) return false;

    try {
      isSaving.value = true;

      final makeDefault = addresses.isEmpty || address.isDefault;
      final batch = _db.batch();
      if (makeDefault) await _clearDefaults(col, batch);
      batch.set(col.doc(), address.copyWith(isDefault: makeDefault).toJson());
      await batch.commit();

      await fetchAddresses();
      AppSnackbar.success("Address added.");
      return true;
    } catch (e) {
      debugPrint("Add address failed: $e");
      AppSnackbar.error("Could not save address. Try again.");
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  Future<bool> updateAddress(AddressModel address) async {
    final col = _col;
    if (col == null || address.id.isEmpty || isSaving.value) return false;

    try {
      isSaving.value = true;

      final batch = _db.batch();
      if (address.isDefault) {
        await _clearDefaults(col, batch, exceptId: address.id);
      }
      final data = address.toJson()..remove(FirestoreKeys.createdAt);
      batch.update(col.doc(address.id), data);
      await batch.commit();

      await fetchAddresses();
      AppSnackbar.success("Address updated.");
      return true;
    } catch (e) {
      debugPrint("Update address failed: $e");
      AppSnackbar.error("Could not update address. Try again.");
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> deleteAddress(String addressId) async {
    final col = _col;
    if (col == null) return;

    try {
      final target = addresses.firstWhereOrNull((a) => a.id == addressId);
      final successor = (target?.isDefault ?? false)
          ? addresses.firstWhereOrNull((a) => a.id != addressId)
          : null;

      final batch = _db.batch();
      batch.delete(col.doc(addressId));
      if (successor != null) {
        batch.update(col.doc(successor.id), {FirestoreKeys.isDefault: true});
      }
      await batch.commit();

      await fetchAddresses();
      AppSnackbar.success("Address removed.");
    } catch (e) {
      debugPrint("Delete address failed: $e");
      AppSnackbar.error("Could not remove address.");
    }
  }

  Future<void> setDefault(String addressId) async {
    final col = _col;
    if (col == null) return;

    try {
      final batch = _db.batch();
      await _clearDefaults(col, batch, exceptId: addressId);
      batch.update(col.doc(addressId), {FirestoreKeys.isDefault: true});
      await batch.commit();

      await fetchAddresses();
    } catch (e) {
      debugPrint("Set default address failed: $e");
      AppSnackbar.error("Could not set default address.");
    }
  }

  Future<void> _clearDefaults(
      CollectionReference<Map<String, dynamic>> col,
      WriteBatch batch, {
        String? exceptId,
      }) async {
    final snapshot =
    await col.where(FirestoreKeys.isDefault, isEqualTo: true).get();
    for (final doc in snapshot.docs) {
      if (doc.id != exceptId) {
        batch.update(doc.reference, {FirestoreKeys.isDefault: false});
      }
    }
  }
}