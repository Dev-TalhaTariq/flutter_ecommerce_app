import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';
import '../../../../../../shared/constants/image_addresses.dart';
import '../../../../../../shared/constants/text_strings.dart';
import '../../../controllers/onboarding_controller.dart';
import '../../widgets/onboarding/on_boarding_skip.dart';
import '../../widgets/onboarding/onboarding_dot_navigation.dart';
import '../../widgets/onboarding/onboarding_next_button.dart';
import '../../widgets/onboarding/onboarding_page.dart';

const _images = [xOnBoardingImage1, xOnBoardingImage2, xOnBoardingImage3];
const _titles = [xOnBoardingTitle1, xOnBoardingTitle2, xOnBoardingTitle3];
const _texts = [xOnBoardingText1, xOnBoardingText2, xOnBoardingText3];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final OnBoardingController _controller;

  @override
  void initState() {
    super.initState();
    assert(
    _images.length == OnBoardingController.pageCount &&
        _titles.length == OnBoardingController.pageCount &&
        _texts.length == OnBoardingController.pageCount,
    'Onboarding content must match OnBoardingController.pageCount',
    );
    _controller = Get.put(OnBoardingController());
  }

  @override
  void dispose() {
    Get.delete<OnBoardingController>();
    super.dispose();
  }

  double _offsetFor(int index) {
    final pageController = _controller.pageController;
    if (!pageController.hasClients || !pageController.position.haveDimensions) {
      return 0;
    }
    return (pageController.page ?? 0) - index;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: OnBoardingSkip(),
              ),
            ),
            Expanded(
              flex: 5,
              child: PageView.builder(
                controller: _controller.pageController,
                onPageChanged: _controller.updatePageIndicator,
                itemCount: _images.length,
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    animation: _controller.pageController,
                    builder: (context, _) => OnBoardingPage(
                      image: _images[index],
                      pageOffset: _offsetFor(index),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.lg,
                ),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(32)),
                  boxShadow: AppColors.cardShadow(isDark),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Obx(
                            () => _TextBlock(
                          index: _controller.currentPageIndex.value,
                        ),
                      ),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OnBoardingDotNavigation(),
                        OnBoardingNextButton(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TextBlock extends StatelessWidget {
  const _TextBlock({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 0.15), end: Offset.zero)
              .animate(animation),
          child: child,
        ),
      ),
      child: Column(
        key: ValueKey(index),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_titles[index], style: textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.sm),
          Text(_texts[index], style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}