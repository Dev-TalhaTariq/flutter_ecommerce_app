import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../models/orders_model.dart';

class OrderStatusBadge extends StatelessWidget {
  final OrderDeliveryStatus status;
  const OrderStatusBadge({super.key, required this.status});

  Color _color() {
    switch (status) {
      case OrderDeliveryStatus.delivered:
        return AppColors.success;
      case OrderDeliveryStatus.cancelled:
      case OrderDeliveryStatus.returned:
        return AppColors.danger;
      case OrderDeliveryStatus.shipped:
        return AppColors.primary;
      case OrderDeliveryStatus.confirmed:
      case OrderDeliveryStatus.placed:
        return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _color();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: AppSpacing.brPill,
      ),
      child: Text(
        deliveryStatusLabel(status),
        style: TextStyle(
            color: color, fontSize: 11.5, fontWeight: FontWeight.w700),
      ),
    );
  }
}