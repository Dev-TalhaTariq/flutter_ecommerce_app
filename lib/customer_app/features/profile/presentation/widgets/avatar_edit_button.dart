import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../shared/constants/app_colors.dart';

class AvatarEditButton extends StatelessWidget {
  const AvatarEditButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.lightSurface, width: 3),
          boxShadow: AppColors.cardShadow(),
        ),
        child: const Icon(
          Iconsax.edit,
          color: AppColors.textOnPrimary,
          size: 18,
        ),
      ),
    );
  }
}
