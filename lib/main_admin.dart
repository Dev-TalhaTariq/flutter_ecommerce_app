import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './admin_panel/admin_bindings/admin_bindings.dart';
import './admin_panel/auth/screens/admin_splash_screen.dart';
import './shared/core/firebase/app_firebase.dart';
import './admin_panel/core/admin_scope.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppFirebase.init();
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AdminBindings(),
      debugShowCheckedModeBanner: false,
      title: 'Store Admin',
      builder: (context, child) =>
          AdminScope(child: child ?? const SizedBox.shrink()),
      home: const AdminSplashScreen(),
    );
  }
}