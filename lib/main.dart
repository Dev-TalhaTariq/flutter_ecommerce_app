import 'package:flutter/material.dart';
import './customer_app/app/app.dart';
import './customer_app/app/startup_error_app.dart';
import './shared/core/firebase/app_firebase.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await startApp();
}

Future<void> startApp() async {
  try {
    await AppFirebase.init();
    runApp(const MyApp());
  } catch (e) {
    debugPrint('Startup error: $e');
    runApp(const StartupErrorApp(onRetry: startApp));
  }
}
