import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../auth/controllers/authentication_repository.dart';
import '../../../../shared/constants/firestore_keys.dart';
import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import '../../../core/utils/validators.dart';
import '../data/user_profile_service.dart';
import '../helpers/email_update_messages.dart';
import '../models/user_model.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final FirebaseAuth _auth = AppFirebase.auth;
  final UserProfileService _service = UserProfileService();

  final Rx<UserModel> user = UserModel.empty().obs;
  final isLoading = false.obs;
  final isUpdating = false.obs;
  final errorMessage = ''.obs;

  String get authEmail => _auth.currentUser?.email ?? '';

  @override
  void onInit() {
    super.onInit();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await fetchUserDetails();
    await syncEmailIfVerified();
  }

  Future<void> fetchUserDetails() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      user.value = UserModel.empty();
      errorMessage.value = 'Please log in again.';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';
      user.value = await _service.fetch(uid) ??
          UserModel(id: uid, fullName: '', email: authEmail);
    } on TimeoutException {
      errorMessage.value = 'Server is not responding. Check your internet.';
    } catch (e) {
      debugPrint('Load profile error: $e');
      errorMessage.value = 'Could not load your profile.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateFullName(String value) async {
    final name = value.trim();
    if (name.isEmpty) {
      AppSnackbar.warning("Name can't be empty.");
      return;
    }
    if (await _updateField(FirestoreKeys.fullName, name)) {
      user.value = user.value.copyWith(fullName: name);
    }
  }

  Future<void> updatePhoneNumber(String value) async {
    final phone = value.trim();
    if (!AppValidators.isValidPhone(phone)) {
      AppSnackbar.warning('Please enter a valid phone number.');
      return;
    }
    if (await _updateField(FirestoreKeys.phoneNumber, phone)) {
      user.value = user.value.copyWith(phoneNumber: phone);
    }
  }

  Future<void> updateProfilePic(String url) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw StateError('No signed-in user');
    await _service.save(uid, FirestoreKeys.profilePic, url);
    user.value = user.value.copyWith(profilePic: url);
  }

  Future<void> updateEmailWithVerification(String newEmail) async {
    final authUser = _auth.currentUser;
    if (authUser == null || isUpdating.value) return;

    final email = newEmail.trim().toLowerCase();
    if (!AppValidators.isValidEmail(email)) {
      AppSnackbar.warning('Please enter a valid email.');
      return;
    }
    if (email == authUser.email?.toLowerCase()) {
      AppSnackbar.warning('This is already your email.');
      return;
    }

    try {
      isUpdating.value = true;
      await authUser.verifyBeforeUpdateEmail(email);
      await AuthenticationRepository.instance.signOut();
      AppSnackbar.success(
        'Verification link sent to the new email. '
            'Verify it, then log in with the new email.',
        title: 'Almost done',
      );
    } on FirebaseAuthException catch (e) {
      AppSnackbar.error(emailUpdateMessage(e));
    } catch (e) {
      debugPrint('Email update error: $e');
      AppSnackbar.error('Could not update email. Try again.');
    } finally {
      isUpdating.value = false;
    }
  }

  Future<void> syncEmailIfVerified() async {
    final authUser = _auth.currentUser;
    final email = authUser?.email;
    if (authUser == null || email == null || !authUser.emailVerified) return;
    if (user.value.isEmpty || email == user.value.email) return;

    try {
      await _service.save(authUser.uid, FirestoreKeys.email, email);
      user.value = user.value.copyWith(email: email);
    } catch (e) {
      debugPrint('Email sync failed: $e');
    }
  }

  Future<bool> _updateField(String field, String value) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null || isUpdating.value) return false;

    try {
      isUpdating.value = true;
      await _service.save(uid, field, value);
      AppSnackbar.success('Updated successfully.');
      return true;
    } catch (e) {
      debugPrint('Profile update error: $e');
      AppSnackbar.error('Update failed. Try again.');
      return false;
    } finally {
      isUpdating.value = false;
    }
  }
}
