import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/user_controller.dart';

class RemovePictureButton extends StatelessWidget {
  const RemovePictureButton({super.key});

  Future<void> _confirmRemove() async {
    final confirmed = await AppDialogs.confirm(
      title: 'Remove Picture',
      message: 'Are you sure you want to remove your profile picture?',
      confirmLabel: 'Remove',
      danger: true,
    );
    if (confirmed) await ProfileController.instance.deleteProfilePicture();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final hasPicture = UserController.instance.user.value.hasProfilePic;
      final busy = ProfileController.instance.isLoading.value;
      if (!hasPicture || busy) return const SizedBox(height: AppSpacing.sm);

      return TextButton.icon(
        onPressed: _confirmRemove,
        style: TextButton.styleFrom(foregroundColor: AppColors.danger),
        icon: const Icon(Iconsax.trash, size: 16),
        label: const Text('Remove Picture'),
      );
    });
  }
}
