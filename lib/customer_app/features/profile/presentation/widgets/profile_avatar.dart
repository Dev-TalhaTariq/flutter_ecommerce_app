import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/network_avatar.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/user_controller.dart';
import './avatar_edit_button.dart';
import './remove_picture_button.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  static const double _size = 140;

  @override
  Widget build(BuildContext context) {
    final profile = ProfileController.instance;
    final userController = UserController.instance;

    return Column(
      children: [
        Obx(() {
          final busy = profile.isLoading.value;

          return SizedBox(
            width: _size + 10,
            height: _size + 10,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: _size,
                  height: _size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.lightSurface,
                      width: 4,
                    ),
                    boxShadow: AppColors.cardShadow(),
                  ),
                  child: busy
                      ? DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.lightSurfaceAlt,
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    ),
                  )
                      : NetworkAvatar(
                    url: userController.user.value.profilePic,
                    size: _size,
                  ),
                ),
                if (!busy)
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: AvatarEditButton(onTap: profile.uploadImage),
                  ),
              ],
            ),
          );
        }),
        const RemovePictureButton(),
      ],
    );
  }
}
