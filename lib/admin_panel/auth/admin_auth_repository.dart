import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../shared/constants/firestore_keys.dart';
import '../../shared/core/firebase/app_firebase.dart';
import './admin_auth_error.dart';
import './admin_role.dart';

typedef AdminInfo = ({AdminRole role, String name});
class AdminAuthRepository {
  AdminAuthRepository({FirebaseAuth? auth, FirebaseFirestore? db})
      : _auth = auth ?? AppFirebase.auth,
        _db = db ?? AppFirebase.db;

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;
  Future<User?> restoreSession() => _auth.authStateChanges().first;

  Stream<User?> authChanges() => _auth.authStateChanges();

  Future<({User user, AdminRole role, String name})> signIn(
      String email,
      String password,
      ) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user;
    if (user == null) {
      throw const AdminAuthException('Login failed. Please try again.');
    }

    try {
      final info = await fetchAdminInfo(user.uid);
      if (info.role == AdminRole.none) {
        throw const AdminAuthException(
          'This account does not have admin access.',
        );
      }
      return (user: user, role: info.role, name: info.name);
    } catch (_) {
      await _auth.signOut();
      rethrow;
    }
  }

  Future<AdminInfo> fetchAdminInfo(String uid) async {
    final doc = await _adminDoc(uid).get(const GetOptions(source: Source.server));
    return _toInfo(doc);
  }

  Stream<AdminInfo> watchAdminInfo(String uid) => _adminDoc(uid)
      .snapshots()
      .where((doc) => doc.exists || !doc.metadata.isFromCache)
      .map(_toInfo);

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  Future<void> signOut() => _auth.signOut();

  DocumentReference<Map<String, dynamic>> _adminDoc(String uid) =>
      _db.collection(FirestoreKeys.admins).doc(uid);

  AdminInfo _toInfo(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final name = data['name']?.toString().trim() ?? '';
    return (
    role: roleFromString(data['role']?.toString()),
    name: name.isEmpty ? 'Admin' : name,
    );
  }
}