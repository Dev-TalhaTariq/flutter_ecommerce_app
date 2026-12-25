import 'package:get/get.dart';
import '../features/store/controllers/bundle_controller.dart';
import '../features/cart/controllers/cart_controller.dart';
import '../features/store/controllers/categories_controller.dart';
import '../features/wishlist/controllers/favorite_controller.dart';
import '../features/home/controllers/home_controller.dart';
import '../features/profile/controllers/user_controller.dart';

class SessionControllers {
  SessionControllers._();

  static void register() {
    _put(UserController.new);
    _put(HomeController.new);
    _put(CategoryController.new);
    _put(CartController.new);
    _put(FavouriteController.new);
    _put(BundleController.new);
  }

  static void dispose() {
    Get.delete<BundleController>(force: true);
    Get.delete<FavouriteController>(force: true);
    Get.delete<CartController>(force: true);
    Get.delete<CategoryController>(force: true);
    Get.delete<HomeController>(force: true);
    Get.delete<UserController>(force: true);
  }

  static void _put<T extends GetxController>(T Function() create) {
    if (!Get.isRegistered<T>()) {
      Get.put<T>(create(), permanent: true);
    }
  }
}