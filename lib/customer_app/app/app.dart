import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../features/auth/presentation/gate/auth_wrapper.dart';
import '../core/theme/app_theme.dart';
import './auth_binding.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'E-Commerce Store',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      initialBinding: AuthBinding(),
      home: const AuthWrapper(),
      builder: (context, child) => SafeArea(
        top: false,
        bottom: true,
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
