import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../core/widgets/fade_slide_in.dart';
import '../../../../../../shared/constants/app_colors.dart';
import '../../../../../../shared/constants/app_spacing.dart';


class _NotificationItem {
  final IconData icon;
  final String title;
  final String body;
  final String time;
  final bool unread;
  const _NotificationItem(
      this.icon, this.title, this.body, this.time, this.unread);
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _demo = [
    _NotificationItem(Iconsax.box, "Order shipped",
        "Your order #A1B2C3D4 is on its way.", "2h ago", true),
    _NotificationItem(Iconsax.discount_shape, "Flash sale live",
        "Up to 40% off on selected items today.", "5h ago", true),
    _NotificationItem(Iconsax.tick_circle, "Order delivered",
        "Your order #99XY was delivered. Enjoy!", "1d ago", false),
    _NotificationItem(Iconsax.wallet_check, "Payment received",
        "We received your payment of Rs 2,400.", "2d ago", false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: _demo.isEmpty
          ? _Empty()
          : ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.lg),
        itemCount: _demo.length,
        itemBuilder: (context, i) {
          final n = _demo[i];
          return FadeSlideIn(
            delay: Duration(milliseconds: 60 * i),
            child: _Tile(item: n),
          );
        },
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final _NotificationItem item;
  const _Tile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: item.unread
            ? AppColors.primarySoft.withValues(alpha: 0.4)
            : AppColors.surface(context),
        borderRadius: AppSpacing.brLg,
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: AppSpacing.brMd,
            ),
            child: Icon(item.icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(item.title,
                          style: Theme.of(context).textTheme.titleMedium),
                    ),
                    if (item.unread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(item.body,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.textSecondary(context))),
                const SizedBox(height: 4),
                Text(item.time,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.textMuted(context))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Iconsax.notification,
              size: 64, color: AppColors.textMuted(context)),
          const SizedBox(height: AppSpacing.md),
          Text("No notifications",
              style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}