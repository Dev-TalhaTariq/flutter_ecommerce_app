import 'package:flutter/material.dart';

import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.image,
    this.pageOffset = 0,
  });

  static const double _blobSize = 300;

  final String image;
  final double pageOffset;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final focus = (1 - pageOffset.abs()).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Transform.scale(
              scale: 0.85 + (focus * 0.15),
              child: Container(
                width: _blobSize,
                height: _blobSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: isDark ? 0.25 : 0.18),
                      AppColors.primary.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            Transform.scale(
              scale: 0.8 + (focus * 0.2),
              child: Opacity(
                opacity: (0.4 + focus * 0.6).clamp(0.0, 1.0),
                child: Image.asset(
                  image,
                  height: MediaQuery.sizeOf(context).height * 0.4,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}