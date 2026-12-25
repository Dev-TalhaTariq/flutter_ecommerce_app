import 'package:flutter/material.dart';

import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/image_addresses.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            xWelcomeImage,
            height: MediaQuery.sizeOf(context).height * 0.2,
          ),
          const SizedBox(height: 8),
          Text(
            "Hello again!",
            style: textTheme.headlineMedium?.copyWith(color: AppColors.primary),
          ),
          Text(
            "We're glad to have you back.",
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}