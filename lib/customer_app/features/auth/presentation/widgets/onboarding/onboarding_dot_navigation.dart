import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../../shared/constants/app_colors.dart';
import '../../../controllers/onboarding_controller.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingController.instance;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SmoothPageIndicator(
      controller: controller.pageController,
      count: OnBoardingController.pageCount,
      onDotClicked: controller.dotNavigationClick,
      effect: ExpandingDotsEffect(
        activeDotColor: AppColors.primary,
        dotColor: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        dotHeight: 8,
        dotWidth: 8,
        expansionFactor: 3.5,
        spacing: 6,
      ),
    );
  }
}