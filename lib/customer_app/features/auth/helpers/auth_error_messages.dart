import 'package:firebase_auth/firebase_auth.dart';

class AuthErrorMessages {
  AuthErrorMessages._();

  static const _offline = 'No internet connection.';
  static const _tooMany = 'Too many attempts. Please try again later.';

  static String signUp(FirebaseAuthException e) => switch (e.code) {
    'weak-password' => 'The password is too weak.',
    'email-already-in-use' => 'An account with this email already exists.',
    'invalid-email' => 'Please enter a valid email.',
    'too-many-requests' => _tooMany,
    'network-request-failed' => _offline,
    _ => 'Could not create account. Try again.',
  };

  static String signIn(FirebaseAuthException e) => switch (e.code) {
    'wrong-password' ||
    'user-not-found' ||
    'invalid-credential' =>
    'Invalid email or password.',
    'user-disabled' => 'This account has been disabled.',
    'too-many-requests' => _tooMany,
    'network-request-failed' => _offline,
    _ => 'Login failed. Please try again.',
  };

  static String? resetPassword(FirebaseAuthException e) => switch (e.code) {
    'invalid-email' => 'Please enter a valid email.',
    'too-many-requests' => _tooMany,
    'network-request-failed' => _offline,
    _ => null,
  };

  static String deleteAccount(FirebaseAuthException e) => switch (e.code) {
    'wrong-password' || 'invalid-credential' => 'Incorrect password.',
    'too-many-requests' => _tooMany,
    'network-request-failed' => _offline,
    _ => 'Could not delete account. Try again.',
  };
}
