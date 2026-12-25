import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../shared/constants/app_colors.dart';

class AuthPrimaryButton extends StatelessWidget {
  final String label;
  final RxBool isLoading;
  final VoidCallback onPressed;
  final double height;

  const AuthPrimaryButton({
    super.key,
    required this.label,
    required this.isLoading,
    required this.onPressed,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Obx(() {
        final loading = isLoading.value;
        return ElevatedButton(
          onPressed: loading ? null : onPressed,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: loading
                ? const SizedBox(
              key: ValueKey('loader'),
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                color: AppColors.textOnPrimary,
              ),
            )
                : Text(label, key: const ValueKey('label')),
          ),
        );
      }),
    );
  }
}