import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../controllers/authentication_repository.dart';
import '../../../../../core/utils/validators.dart';
import '../../widgets/auth_footer_link.dart';
import '../../widgets/auth_primary_button.dart';
import '../../widgets/auth_text_field.dart';
import '../forget_password/forget_password.dart';
import '../signup_screen/signup_screen.dart';
import './login_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  final _auth = AuthenticationRepository.instance;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _auth.signIn(_email.text.trim().toLowerCase(), _password.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: AutofillGroup(
              child: Column(
                children: [
                  const LoginHeader(),
                  const SizedBox(height: AppSpacing.xl),
                  AuthTextField(
                    controller: _email,
                    label: "Email",
                    hint: "example@gmail.com",
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.email],
                    validator: AppValidators.email,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AuthTextField(
                    controller: _password,
                    label: "Password",
                    hint: "••••••",
                    icon: Icons.lock_outline,
                    isPassword: true,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.password],
                    onSubmitted: (_) => _submit(),
                    validator: AppValidators.loginPassword,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () =>
                          Get.to(() => const ForgetPasswordScreen()),
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AuthPrimaryButton(
                    label: "Login",
                    isLoading: _auth.isLoading,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AuthFooterLink(
                    prompt: "Don't have an account?",
                    actionText: "Sign Up",
                    onTap: () => Get.off(() => const SignupScreen()),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
