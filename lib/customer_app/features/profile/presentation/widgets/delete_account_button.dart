import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../screens/profile_actions.dart';

class DeleteAccountButton extends StatelessWidget {
  const DeleteAccountButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: ProfileActions.deleteAccount,
      style: TextButton.styleFrom(foregroundColor: AppColors.danger),
      icon: const Icon(Icons.delete_forever, size: 22),
      label: const Text('Delete Account'),
    );
  }
}
