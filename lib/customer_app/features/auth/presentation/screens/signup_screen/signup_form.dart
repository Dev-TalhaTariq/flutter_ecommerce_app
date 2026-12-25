import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../controllers/authentication_repository.dart';
import '../../../../../core/utils/validators.dart';
import '../../widgets/auth_footer_link.dart';
import '../../widgets/auth_primary_button.dart';
import '../../widgets/auth_text_field.dart';
import '../login_screen/login_screen.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  final _auth = AuthenticationRepository.instance;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _auth.createUser(
      _email.text.trim().toLowerCase(),
      _password.text,
      _name.text.trim(),
      _phone.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthTextField(
              controller: _name,
              label: "Full Name",
              hint: "Enter your full name",
              icon: Iconsax.user,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              validator: (v) => AppValidators.notEmpty(v, "Full name"),
            ),
            const SizedBox(height: AppSpacing.md),
            AuthTextField(
              controller: _phone,
              label: "Phone Number",
              hint: "03xxxxxxxxx",
              icon: Iconsax.call,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: AppValidators.phone,
            ),
            const SizedBox(height: AppSpacing.md),
            AuthTextField(
              controller: _email,
              label: "Email",
              hint: "Enter your email address",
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
              hint: "Create a password",
              icon: Iconsax.password_check,
              isPassword: true,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.newPassword],
              onSubmitted: (_) => _submit(),
              validator: AppValidators.password,
            ),
            const SizedBox(height: AppSpacing.xl),
            AuthPrimaryButton(
              label: "Create Account",
              isLoading: _auth.isLoading,
              onPressed: _submit,
            ),
            const SizedBox(height: AppSpacing.sm),
            AuthFooterLink(
              prompt: "Already have an account?",
              actionText: "Login",
              onTap: () => Get.off(() => const LoginScreen()),
            ),
          ],
        ),
      ),
    );
  }
}