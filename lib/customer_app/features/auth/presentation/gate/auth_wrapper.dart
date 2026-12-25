import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../../../shared/core/firebase/app_firebase.dart';
import '../../data/onboarding_storage.dart';
import '../screens/email_verification/email_verification.dart';
import '../screens/onboarding_screen/onboarding_screen.dart';
import '../screens/welcome_screen/welcome_screen.dart';
import './loading_screen.dart';
import './signed_in_shell.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  late final Future<bool> _onboardingDone = OnboardingStorage.isDone();
  late final Stream<User?> _userChanges = AppFirebase.auth.userChanges();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _onboardingDone,
      builder: (context, onboarding) {
        if (onboarding.connectionState != ConnectionState.done) {
          return const LoadingScreen();
        }
        if (onboarding.data != true) return const OnboardingScreen();
        return _buildForUser();
      },
    );
  }

  Widget _buildForUser() {
    return StreamBuilder<User?>(
      stream: _userChanges,
      builder: (context, auth) {
        if (auth.connectionState == ConnectionState.waiting) {
          return const LoadingScreen();
        }
        final user = auth.data;
        if (auth.hasError || user == null) return const WelcomeScreen();
        if (!user.emailVerified) return const VerifyEmailScreen();
        return const SignedInShell();
      },
    );
  }
}
