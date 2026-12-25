import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../cart/presentation/screens/cartpage.dart';
import '../../../orders/presentation/screens/orders_screen.dart';
import './addresses_screen.dart';
import './chat/support_chat_screen.dart';
import './notification/notifications_screen.dart';
import './payments/payment_method_screen.dart';


class AccountMenuItem {
  const AccountMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.page,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget Function() page;
}

List<AccountMenuItem> get accountMenuItems => [
  AccountMenuItem(
    icon: Iconsax.location,
    title: "Delivery Addresses",
    subtitle: "Manage your saved addresses",
    page: () => const AddressesScreen(),
  ),
  AccountMenuItem(
    icon: Iconsax.shopping_cart,
    title: "Cart",
    subtitle: "Items in your cart & checkout",
    page: () => CartScreen(),
  ),
  AccountMenuItem(
    icon: Iconsax.bag_happy,
    title: "Orders",
    subtitle: "In-progress and completed orders",
    page: () => const OrdersScreen(),
  ),
  AccountMenuItem(
    icon: Iconsax.notification,
    title: "Notifications",
    subtitle: "Your notification messages",
    page: () => const NotificationsScreen(),
  ),
  AccountMenuItem(
    icon: Iconsax.bank,
    title: "Payment Options",
    subtitle: "Saved payment details",
    page: () => const PaymentMethodsScreen(),
  ),
  AccountMenuItem(
    icon: Iconsax.message,
    title: "Chat",
    subtitle: "Chat with customer support",
    page: () => const SupportChatScreen(),
  ),
];
