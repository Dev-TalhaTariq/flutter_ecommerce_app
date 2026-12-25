import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../firebase_options.dart';

class AppFirebase {
  AppFirebase._();

  static Future<void> init() async {
    if (Firebase.apps.isNotEmpty) return;
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  static FirebaseAuth get auth => FirebaseAuth.instance;

  static FirebaseFirestore get db => FirebaseFirestore.instance;

  static FirebaseStorage get storage => FirebaseStorage.instance;

  @Deprecated('Use auth instead')
  static FirebaseAuth get customerAuth => auth;

  @Deprecated('Use auth instead')
  static FirebaseAuth get adminAuth => auth;

  @Deprecated('Use db instead')
  static FirebaseFirestore get customerDb => db;

  @Deprecated('Use db instead')
  static FirebaseFirestore get adminDb => db;

  @Deprecated('Use storage instead')
  static FirebaseStorage get customerStorage => storage;

  @Deprecated('Use storage instead')
  static FirebaseStorage get adminStorage => storage;
}