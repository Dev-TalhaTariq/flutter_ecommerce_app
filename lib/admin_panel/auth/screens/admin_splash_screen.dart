import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_auth_controller.dart';

class AdminSplashScreen extends StatelessWidget {
  const AdminSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AdminAuthController.instance;
    return Scaffold(
      body: Center(
        child: Obx(() {
          if (!auth.restoreFailed.value) return const CircularProgressIndicator();
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(auth.errorMessage.value ?? '', textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: auth.restoreSession,
                  child: const Text('Try again'),
                ),
                TextButton(onPressed: auth.logout, child: const Text('Sign out')),
              ],
            ),
          );
        }),
      ),
    );
  }
}