import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../models/user_model.dart';

class UserProfileService {
  static const _timeout = Duration(seconds: 10);

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      AppFirebase.db.collection(FirestoreKeys.users).doc(uid);

  Future<UserModel?> fetch(String uid) async {
    final snapshot = await _doc(uid).get().timeout(_timeout);
    return snapshot.exists ? UserModel.fromSnapshot(snapshot) : null;
  }

  Future<void> save(String uid, String field, String value) {
    return _doc(uid)
        .set({field: value}, SetOptions(merge: true))
        .timeout(_timeout);
  }
}
