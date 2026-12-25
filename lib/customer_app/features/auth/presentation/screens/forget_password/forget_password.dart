import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../controllers/authentication_repository.dart';
import '../../../../../core/utils/validators.dart';
import '../../widgets/auth_primary_button.dart';
import '../../widgets/auth_text_field.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  final _auth = AuthenticationRepository.instance;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final sent = await _auth.resetPassword(_email.text.trim().toLowerCase());
    if (sent && mounted) Get.back();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Forgot Password")),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Iconsax.lock_1,
                    size: 42,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text("Reset your password", style: textTheme.headlineMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  "Enter your email and we'll send you a link to reset your password.",
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xl),
                AuthTextField(
                  controller: _email,
                  label: "Email",
                  hint: "example@gmail.com",
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.email],
                  onSubmitted: (_) => _submit(),
                  validator: AppValidators.email,
                ),
                const SizedBox(height: AppSpacing.lg),
                AuthPrimaryButton(
                  label: "Send Reset Link",
                  isLoading: _auth.isLoading,
                  onPressed: _submit,
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: TextButton(
                    onPressed: () => Get.back(),
                    child: const Text("Back to Login"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}