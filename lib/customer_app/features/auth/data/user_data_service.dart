import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/constants/storage_paths.dart';
import '../../../../shared/core/firebase/app_firebase.dart';

class UserDataService {
  static const _batchSize = 450;

  final FirebaseFirestore _db = AppFirebase.db;
  final FirebaseStorage _storage = AppFirebase.storage;

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _db.collection(FirestoreKeys.users).doc(uid);

  Future<void> createProfile({
    required String uid,
    required String email,
    required String fullName,
    required String phone,
  }) {
    return _userDoc(uid).set({
      FirestoreKeys.email: email,
      FirestoreKeys.fullName: fullName,
      FirestoreKeys.phoneNumber: phone,
      FirestoreKeys.profilePic: '',
      FirestoreKeys.createdAt: FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteAll(String uid) async {
    final userDoc = _userDoc(uid);

    for (final name in [FirestoreKeys.addresses, FirestoreKeys.wishlist]) {
      final docs = (await userDoc.collection(name).get()).docs;
      for (var start = 0; start < docs.length; start += _batchSize) {
        final batch = _db.batch();
        for (final doc in docs.skip(start).take(_batchSize)) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      }
    }
    await userDoc.delete();
    await _deleteProfilePic(uid);
  }

  Future<void> _deleteProfilePic(String uid) async {
    try {
      await _storage.ref(StoragePaths.profilePic(uid)).delete();
    } on FirebaseException catch (e) {
      if (e.code != 'object-not-found') {
        debugPrint('Profile picture cleanup failed: $e');
      }
    }
  }
}
