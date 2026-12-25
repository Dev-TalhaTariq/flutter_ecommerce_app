import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/user_controller.dart';
import '../widgets/delete_account_button.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/profile_error_view.dart';
import '../widgets/profile_info_section.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserController _user = UserController.instance;

  @override
  void initState() {
    super.initState();
    Get.put(ProfileController());
  }

  @override
  void dispose() {
    Get.delete<ProfileController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Iconsax.arrow_left),
        ),
        title: const Text('Profile'),
      ),
      body: Obx(_buildBody),
    );
  }

  Widget _buildBody() {
    final user = _user.user.value;
    final isLoading = _user.isLoading.value;
    final error = _user.errorMessage.value;

    if (user.isEmpty) {
      if (isLoading) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      }
      return ProfileErrorView(message: error, onRetry: _user.fetchUserDetails);
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          const SizedBox(height: AppSpacing.lg),
          const Center(child: ProfileAvatar()),
          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.md),
          ProfileInfoSection(user: user),
          const SizedBox(height: AppSpacing.md),
          const Divider(),
          const SizedBox(height: AppSpacing.sm),
          const Center(child: DeleteAccountButton()),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}
