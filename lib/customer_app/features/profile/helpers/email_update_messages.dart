import 'package:firebase_auth/firebase_auth.dart';

String emailUpdateMessage(FirebaseAuthException e) => switch (e.code) {
  'requires-recent-login' => 'Please log in again, then retry.',
  'email-already-in-use' =>
  'This email is already used by another account.',
  'invalid-email' => 'Please enter a valid email.',
  'network-request-failed' => 'No internet connection.',
  _ => 'Could not update email. Try again.',
};
