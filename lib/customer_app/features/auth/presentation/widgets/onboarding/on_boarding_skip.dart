import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../shared/constants/app_colors.dart';
import '../../../controllers/onboarding_controller.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;

    return Obx(() {
      final hidden = controller.isLastPage;

      return AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: hidden ? 0 : 1,
        child: TextButton(
          onPressed: hidden ? null : controller.skipPage,
          child: Text(
            "Skip",
            style: TextStyle(
              color: AppColors.textMuted(context),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    });
  }
}