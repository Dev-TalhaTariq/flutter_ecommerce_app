import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_colors.dart';

class AuthFooterLink extends StatelessWidget {
  final String prompt;
  final String actionText;
  final VoidCallback onTap;

  const AuthFooterLink({
    super.key,
    required this.prompt,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: onTap,
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: prompt,
                style: TextStyle(color: AppColors.textSecondary(context)),
              ),
              TextSpan(
                text: " $actionText",
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}