import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../controllers/order_controller.dart';
import './order_detail_screen.dart';
import '../widgets/order_card.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late final OrderController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<OrderController>()
        ? OrderController.instance
        : Get.put(OrderController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchMyOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Orders")),
      body: Obx(() {
        if (controller.isLoadingOrders.value && controller.myOrders.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        if (controller.ordersError.value != null &&
            controller.myOrders.isEmpty) {
          return _OrdersError(
            message: controller.ordersError.value!,
            onRetry: controller.fetchMyOrders,
          );
        }
        if (controller.myOrders.isEmpty) {
          return _EmptyOrders();
        }
        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: controller.fetchMyOrders,
          child: ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: controller.myOrders.length,
            itemBuilder: (context, index) {
              final order = controller.myOrders[index];
              return FadeSlideIn(
                delay: Duration(milliseconds: 60 * index),
                child: OrderCard(
                  order: order,
                  onTap: () => Get.to(() => OrderDetailScreen(order: order)),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Iconsax.bag, size: 64, color: AppColors.textMuted(context)),
          const SizedBox(height: AppSpacing.md),
          Text("No orders yet", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            "When you place an order, it'll show up here.",
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: AppColors.textMuted(context)),
          ),
        ],
      ),
    );
  }
}

class _OrdersError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _OrdersError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.wifi_square,
              size: 56,
              color: AppColors.textMuted(context),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Iconsax.refresh),
              label: const Text("Try again"),
            ),
          ],
        ),
      ),
    );
  }
}
