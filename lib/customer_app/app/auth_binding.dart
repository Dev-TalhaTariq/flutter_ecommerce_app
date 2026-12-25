import 'package:get/get.dart';

import '../features/auth/controllers/authentication_repository.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AuthenticationRepository>()) {
      Get.put(AuthenticationRepository(), permanent: true);
    }
  }
}
