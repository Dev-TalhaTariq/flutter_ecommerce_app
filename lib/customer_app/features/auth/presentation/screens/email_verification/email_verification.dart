import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../controllers/authentication_repository.dart';
import '../../../../../../shared/core/firebase/app_firebase.dart';
import '../../../../../core/theme/app_snackbar.dart';
import '../login_screen/login_screen.dart';
import '../signup_screen/signup_screen.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  static const _pollInterval = Duration(seconds: 4);
  static const _resendCooldownSeconds = 30;

  final FirebaseAuth _auth = AppFirebase.auth;

  Timer? _pollTimer;
  Timer? _cooldownTimer;
  int _cooldown = 0;
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    _pollTimer = Timer.periodic(
      _pollInterval,
          (_) => _checkVerified(silent: true),
    );
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _cooldownTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkVerified({bool silent = false}) async {
    if (_checking) return;
    _checking = true;
    try {
      await _auth.currentUser?.reload();
      if (!mounted) return;

      if (_auth.currentUser?.emailVerified ?? false) {
        _pollTimer?.cancel();
      } else if (!silent) {
        AppSnackbar.warning(
          "Please verify your email first.",
          title: "Not Verified",
        );
      }
    } catch (_) {
      if (mounted && !silent) {
        AppSnackbar.error("Could not check status. Try again.");
      }
    } finally {
      _checking = false;
    }
  }

  Future<void> _resend() async {
    if (_cooldown > 0) return;
    try {
      await _auth.currentUser?.sendEmailVerification();
      if (!mounted) return;
      AppSnackbar.success("Verification link sent. Check your inbox.");
      _startCooldown();
    } on FirebaseAuthException catch (err) {
      if (err.code == 'too-many-requests') {
        AppSnackbar.error("Too many requests. Please wait a moment.");
        if (mounted) _startCooldown();
      } else {
        AppSnackbar.error("Could not send the email. Try again.");
      }
    } catch (_) {
      AppSnackbar.error("Could not send the email. Try again.");
    }
  }

  void _startCooldown() {
    setState(() => _cooldown = _resendCooldownSeconds);
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _cooldown <= 1) {
        timer.cancel();
        if (mounted) setState(() => _cooldown = 0);
        return;
      }
      setState(() => _cooldown--);
    });
  }

  Future<void> _leaveTo(Widget Function() page) async {
    _pollTimer?.cancel();
    try {
      await _auth.signOut();
    } catch (e) {
      debugPrint("SignOut error: $e");
    }
    Get.offAll(page);
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    final muted = AppColors.textMuted(context);
    final secondary = AppColors.textSecondary(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => AuthenticationRepository.instance.signOut(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Iconsax.sms_tracking,
                  size: 56,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                "Verify your email",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                "We've sent a verification link to\n${user?.email ?? 'your email'}",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primary.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    "Waiting for verification...",
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: muted),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () => _checkVerified(),
                  child: const Text("I have verified"),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: _cooldown > 0 ? null : _resend,
                child: Text(
                  _cooldown > 0 ? "Resend in ${_cooldown}s" : "Resend email",
                  style: TextStyle(
                    color: _cooldown > 0 ? muted : AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () => _leaveTo(() => const SignupScreen()),
                    child: Text(
                      "Change Email",
                      style: TextStyle(color: secondary),
                    ),
                  ),
                  Text("•", style: TextStyle(color: muted)),
                  TextButton(
                    onPressed: () => _leaveTo(() => const LoginScreen()),
                    child: Text(
                      "Back to Login",
                      style: TextStyle(color: secondary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}