import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/widgets/fade_slide_in.dart';
import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../../../../shared/constants/image_addresses.dart';
import '../../../../../../shared/constants/text_strings.dart';
import '../login_screen/login_screen.dart';
import '../signup_screen/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.lg,
    AppSpacing.xl,
    AppSpacing.lg,
    AppSpacing.lg,
  );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final minHeight = (constraints.maxHeight - _padding.vertical)
                .clamp(0.0, double.infinity)
                .toDouble();

            return SingleChildScrollView(
              padding: _padding,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: FadeSlideIn(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Welcome to",
                        style: textTheme.titleLarge
                            ?.copyWith(color: AppColors.primary),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        "E-COMMERCE STORE",
                        style: textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        xWelcomeText,
                        style: textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Image.asset(
                        xWelcomeImage,
                        height: MediaQuery.sizeOf(context).height * 0.4,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () => Get.to(() => const SignupScreen()),
                          child: const Text("SIGN UP"),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton(
                          onPressed: () => Get.to(() => const LoginScreen()),
                          child: const Text("LOG IN"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}