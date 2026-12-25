import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../controllers/onboarding_controller.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({super.key});

  static const double _height = 58;
  static const double _collapsedWidth = 58;
  static const double _expandedWidth = 200;

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;

    return Obx(() {
      final isLast = controller.isLastPage;
      final radius = BorderRadius.circular(isLast ? 16 : 29);

      return AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        width: isLast ? _expandedWidth : _collapsedWidth,
        height: _height,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: radius,
            onTap: controller.nextPage,
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: isLast
                    ? const Row(
                  key: ValueKey('start'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Get Started",
                      style: TextStyle(
                        color: AppColors.textOnPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: AppSpacing.sm),
                    Icon(
                      Iconsax.arrow_right_3,
                      color: AppColors.textOnPrimary,
                      size: 20,
                    ),
                  ],
                )
                    : const Icon(
                  Iconsax.arrow_right_3,
                  key: ValueKey('arrow'),
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}