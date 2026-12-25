import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../auth/controllers/authentication_repository.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../../shared/constants/app_colors.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  Future<void> _logout() async {
    final confirmed = await AppDialogs.confirm(
      title: 'Logout',
      message: 'Are you sure you want to log out?',
      confirmLabel: 'Logout',
      danger: true,
    );
    if (confirmed) await AuthenticationRepository.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: _logout,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.danger,
          minimumSize: const Size(0, 50),
          side: const BorderSide(color: AppColors.danger),
        ),
        icon: const Icon(Iconsax.logout, size: 20),
        label: const Text('Logout'),
      ),
    );
  }
}
