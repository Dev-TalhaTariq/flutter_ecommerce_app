import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/admin_role.dart';
import '../../auth/controllers/admin_auth_controller.dart';

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AdminAuthController.instance;
    return Obx(
          () => Wrap(
        spacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            'Welcome back, ${auth.adminName.value}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          Chip(label: Text(roleLabel(auth.role.value))),
        ],
      ),
    );
  }
}
