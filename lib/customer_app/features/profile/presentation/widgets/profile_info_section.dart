import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../controllers/user_controller.dart';
import '../../models/user_model.dart';
import '../screens/profile_actions.dart';
import './profile_list_tile.dart';

class ProfileInfoSection extends StatelessWidget {
  const ProfileInfoSection({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Profile Information',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppSpacing.sm),
        ProfileListTile(
          icon: Iconsax.user,
          title: 'Name',
          subtitle: user.fullName,
          onSave: controller.updateFullName,
        ),
        ProfileListTile(
          icon: Icons.email_outlined,
          title: 'Email',
          subtitle: user.email,
          onTap: ProfileActions.changeEmail,
        ),
        ProfileListTile(
          icon: Icons.call,
          title: 'Phone',
          subtitle: user.phoneNumber,
          keyboardType: TextInputType.phone,
          onSave: controller.updatePhoneNumber,
        ),
        ProfileListTile(
          icon: Iconsax.password_check,
          title: 'Password',
          subtitle: 'Tap to receive reset link',
          onTap: ProfileActions.resetPassword,
        ),
      ],
    );
  }
}
