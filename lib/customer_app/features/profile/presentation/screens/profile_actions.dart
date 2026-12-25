import 'package:flutter/material.dart';
import '../../../auth/controllers/authentication_repository.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../controllers/user_controller.dart';

class ProfileActions {
  ProfileActions._();

  static Future<void> changeEmail() async {
    final user = UserController.instance;
    final email = await AppDialogs.prompt(
      title: 'Change Email',
      label: 'New email',
      confirmLabel: 'Send verification link',
      initialValue: user.authEmail,
      keyboardType: TextInputType.emailAddress,
    );
    if (email == null) return;
    await user.updateEmailWithVerification(email);
  }

  static Future<void> resetPassword() async {
    final email = UserController.instance.authEmail;
    final confirmed = await AppDialogs.confirm(
      title: 'Reset Password',
      message: 'Send a password reset link to $email?',
      confirmLabel: 'Send',
    );
    if (!confirmed) return;
    await AuthenticationRepository.instance.resetPassword(email);
  }

  static Future<void> deleteAccount() async {
    final password = await AppDialogs.prompt(
      title: 'Delete Account',
      message: 'This action cannot be undone. Enter your password to confirm.',
      label: 'Password',
      confirmLabel: 'Delete',
      obscure: true,
      danger: true,
    );
    if (password == null) return;
    await AuthenticationRepository.instance.deleteAccount(password);
  }
}
