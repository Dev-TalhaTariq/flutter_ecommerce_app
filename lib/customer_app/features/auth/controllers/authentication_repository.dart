import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../shared/core/firebase/app_firebase.dart';
import '../../../core/theme/app_snackbar.dart';
import '../data/user_data_service.dart';
import '../presentation/gate/auth_wrapper.dart';
import '../helpers/auth_error_messages.dart';
import '../helpers/auth_validator.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  static const _resetSent = 'If an account exists, a reset link has been sent.';

  final FirebaseAuth _auth = AppFirebase.auth;
  final UserDataService _userData = UserDataService();

  final isLoading = false.obs;

  User? get currentUser => _auth.currentUser;

  Future<void> createUser(
    String email,
    String password,
    String fullName,
    String phone,
  ) async {
    if (isLoading.value) return;

    final cleanEmail = email.trim();
    final cleanName = fullName.trim();
    final cleanPhone = phone.trim();

    final error = AuthValidator.signUp(
      email: cleanEmail,
      password: password,
      fullName: cleanName,
      phone: cleanPhone,
    );
    if (error != null) {
      AppSnackbar.warning(error);
      return;
    }

    try {
      isLoading.value = true;

      final credential = await _auth.createUserWithEmailAndPassword(
        email: cleanEmail,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        AppSnackbar.error('Account creation failed. Try again.');
        return;
      }

      try {
        await _userData.createProfile(
          uid: user.uid,
          email: cleanEmail,
          fullName: cleanName,
          phone: cleanPhone,
        );
      } catch (e) {
        debugPrint('Create profile error: $e');
        await _removeIncompleteAccount(user);
        AppSnackbar.error('Could not save your profile. Please try again.');
        return;
      }

      final emailSent = await _sendVerification(user);
      _openAuthGate();

      if (emailSent) {
        AppSnackbar.success('Account created! Please verify your email.');
      } else {
        AppSnackbar.warning(
          'Account created, but the verification email could not be sent. '
          'Please resend it.',
        );
      }
    } on FirebaseAuthException catch (e) {
      AppSnackbar.error(AuthErrorMessages.signUp(e), title: 'Signup Error');
    } catch (e) {
      debugPrint('Signup error: $e');
      AppSnackbar.error('Something went wrong. Try again.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signIn(String email, String password) async {
    if (isLoading.value) return;

    final cleanEmail = email.trim();
    final error = AuthValidator.signIn(cleanEmail, password);
    if (error != null) {
      AppSnackbar.error(error);
      return;
    }

    try {
      isLoading.value = true;
      await _auth.signInWithEmailAndPassword(
        email: cleanEmail,
        password: password,
      );
      _openAuthGate();
    } on FirebaseAuthException catch (e) {
      AppSnackbar.error(AuthErrorMessages.signIn(e));
    } catch (e) {
      debugPrint('Sign in error: $e');
      AppSnackbar.error('An unexpected error occurred.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      _openAuthGate();
    } catch (e) {
      debugPrint('Sign out error: $e');
      AppSnackbar.error('Could not sign out. Try again.');
    }
  }

  Future<bool> resetPassword(String email) async {
    if (isLoading.value) return false;

    final cleanEmail = email.trim();
    final error = AuthValidator.email(cleanEmail);
    if (error != null) {
      AppSnackbar.error(error);
      return false;
    }

    try {
      isLoading.value = true;
      await _auth.sendPasswordResetEmail(email: cleanEmail);
      AppSnackbar.success(_resetSent);
      return true;
    } on FirebaseAuthException catch (e) {
      final message = AuthErrorMessages.resetPassword(e);
      if (message != null) {
        AppSnackbar.error(message);
        return false;
      }
      AppSnackbar.success(_resetSent);
      return true;
    } catch (e) {
      debugPrint('Reset password error: $e');
      AppSnackbar.error('Something went wrong. Try again.');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAccount(String password) async {
    if (isLoading.value) return;

    final user = _auth.currentUser;
    final email = user?.email;
    if (user == null || email == null) return;

    if (password.isEmpty) {
      AppSnackbar.error('Please enter your password.');
      return;
    }

    try {
      isLoading.value = true;

      await user.reauthenticateWithCredential(
        EmailAuthProvider.credential(email: email, password: password),
      );
      await _userData.deleteAll(user.uid);
      await user.delete();

      _openAuthGate();
      AppSnackbar.warning(
        'Your account has been deleted.',
        title: 'Account Deleted',
      );
    } on FirebaseAuthException catch (e) {
      AppSnackbar.error(AuthErrorMessages.deleteAccount(e));
    } catch (e) {
      debugPrint('Delete account error: $e');
      AppSnackbar.error('Could not delete account. Try again.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> _sendVerification(User user) async {
    try {
      await user.sendEmailVerification();
      return true;
    } catch (e) {
      debugPrint('Verification email error: $e');
      return false;
    }
  }

  Future<void> _removeIncompleteAccount(User user) async {
    try {
      await user.delete();
    } catch (e) {
      debugPrint('Incomplete account cleanup failed: $e');
      await _auth.signOut();
    }
  }

  void _openAuthGate() => Get.offAll(() => const AuthWrapper());
}
