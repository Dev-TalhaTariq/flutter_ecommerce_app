import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../shared/constants/storage_paths.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import './user_controller.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final FirebaseAuth _auth = AppFirebase.auth;
  final FirebaseStorage _storage = AppFirebase.storage;
  final ImagePicker _picker = ImagePicker();

  final isLoading = false.obs;
  bool _isPicking = false;

  Future<void> uploadImage() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null || isLoading.value || _isPicking) return;

    try {
      _isPicking = true;
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 70,
      );
      if (picked == null) return;

      isLoading.value = true;

      final ref = _storage.ref(StoragePaths.profilePic(uid));
      await ref.putFile(
        File(picked.path),
        SettableMetadata(contentType: 'image/jpeg'),
      );
      final url = _withCacheBuster(await ref.getDownloadURL());

      await UserController.instance.updateProfilePic(url);
      AppSnackbar.success("Profile picture updated!");
    } catch (e) {
      debugPrint("Profile picture upload failed: $e");
      AppSnackbar.error("Upload failed. Please try again.");
    } finally {
      _isPicking = false;
      isLoading.value = false;
    }
  }

  Future<void> deleteProfilePicture() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null || isLoading.value) return;

    try {
      isLoading.value = true;

      await UserController.instance.updateProfilePic("");

      try {
        await _storage.ref(StoragePaths.profilePic(uid)).delete();
      } on FirebaseException catch (e) {
        if (e.code != 'object-not-found') {
          debugPrint("Profile picture cleanup failed: $e");
        }
      }

      AppSnackbar.success("Profile picture removed.");
    } catch (e) {
      debugPrint("Profile picture removal failed: $e");
      AppSnackbar.error("Could not remove picture. Try again.");
    } finally {
      isLoading.value = false;
    }
  }

  String _withCacheBuster(String url) {
    final uri = Uri.parse(url);
    return uri.replace(queryParameters: {
      ...uri.queryParameters,
      'v': DateTime.now().millisecondsSinceEpoch.toString(),
    }).toString();
  }
}
