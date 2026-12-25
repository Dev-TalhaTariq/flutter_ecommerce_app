import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../../../core/widgets/network_avatar.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../controllers/user_controller.dart';
import '../screens/profile_screen.dart';

class AccountHeader extends StatelessWidget {
  const AccountHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final userController = UserController.instance;

    return GradientHeader(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        MediaQuery.paddingOf(context).top + AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Account",
            style: textTheme.headlineMedium
                ?.copyWith(color: AppColors.textOnPrimary),
          ),
          const SizedBox(height: AppSpacing.lg),
          GestureDetector(
            onTap: () {
              if (userController.user.value.isEmpty) {
                userController.fetchUserDetails();
              } else {
                Get.to(() => const ProfileScreen());
              }
            },
            child: Obx(() {
              final user = userController.user.value;
              final isLoading = userController.isLoading.value;
              final error = userController.errorMessage.value;

              var name = user.fullName;
              var detail = user.email;
              if (user.isEmpty) {
                name = isLoading ? 'Loading...' : 'Tap to retry';
                detail = error;
              } else if (name.isEmpty) {
                name = 'Add your name';
              }

              return Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(
                        color: AppColors.textOnPrimary.withValues(alpha: 0.6),
                        width: 2,
                      ),
                    ),
                    child: NetworkAvatar(url: user.profilePic, size: 58),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: textTheme.titleLarge
                              ?.copyWith(color: AppColors.textOnPrimary),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          detail,
                          style: textTheme.bodySmall?.copyWith(
                            color:
                            AppColors.textOnPrimary.withValues(alpha: 0.85),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.textOnPrimary.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Iconsax.edit,
                      size: 18,
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
