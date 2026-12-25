import 'package:firebase_auth/firebase_auth.dart';

class AdminAuthException implements Exception {
  const AdminAuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

String adminAuthErrorMessage(Object error) {
  if (error is AdminAuthException) return error.message;

  if (error is FirebaseAuthException) {
    switch (error.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'invalid-email':
        return 'Please enter a valid email.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Try again later.';
      case 'network-request-failed':
        return 'No internet connection.';
      default:
        return 'Login failed. Please try again.';
    }
  }

  if (error is FirebaseException) {
    if (error.code == 'unavailable' || error.code == 'network-request-failed') {
      return 'Unable to verify admin access. Check your connection and try again.';
    }
    if (error.code == 'permission-denied') {
      return 'Unable to verify admin access. Contact an administrator.';
    }
  }

  return 'Something went wrong. Please try again.';
}
