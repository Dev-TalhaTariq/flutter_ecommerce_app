import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/controllers/cart_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/presentation/screens/cartpage.dart';
import 'package:new_ecommerce_app/customer_app/features/home/presentation/screens/homepage.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/presentation/screens/account_screen.dart';
import 'package:new_ecommerce_app/customer_app/features/store/presentation/screens/store.dart';
import 'package:new_ecommerce_app/customer_app/core/session_controllers.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _index = 0;

  final _pages = const [Homepage(), Store(), CartScreen(), AccountPage()];

  @override
  void initState() {
    super.initState();
    SessionControllers.register();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Iconsax.home),
            label: "Home",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Iconsax.shop),
            label: "Store",
          ),
          BottomNavigationBarItem(
            icon: Obx(
              () => Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.shopping_bag_outlined),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: -9,
                      top: -5,
                      child: Container(
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          cart.itemCount > 99 ? "99+" : "${cart.itemCount}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            label: "Cart",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Iconsax.user),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
