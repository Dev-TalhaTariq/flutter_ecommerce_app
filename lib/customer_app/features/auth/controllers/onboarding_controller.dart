import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../presentation/gate/auth_wrapper.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  static const int pageCount = 3;
  static const String _onboardingKey = 'onboarding_done';

  final pageController = PageController();
  final currentPageIndex = 0.obs;

  bool get isLastPage => currentPageIndex.value == pageCount - 1;

  void updatePageIndicator(int index) => currentPageIndex.value = index;

  void dotNavigationClick(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> nextPage() async {
    if (isLastPage) {
      await _completeOnboarding();
      return;
    }
    await pageController.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> skipPage() => _completeOnboarding();

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
    Get.offAll(() => const AuthWrapper());
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
