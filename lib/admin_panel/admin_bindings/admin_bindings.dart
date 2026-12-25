import 'package:get/get.dart';

import '../auth/controllers/admin_auth_controller.dart';
import '../controller/manage_order_controller.dart';
import '../controller/navigation_controller.dart';

class AdminBindings extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AdminAuthController>()) {
      Get.put(AdminAuthController(), permanent: true);
    }
    if (!Get.isRegistered<NavigationController>()) {
      Get.put(NavigationController(), permanent: true);
    }
    if (!Get.isRegistered<AdminOrderController>()) {
      Get.lazyPut(() => AdminOrderController(), fenix: true);
    }
  }
}
