import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../models/orders_model.dart';

class DeliveryTimeline extends StatelessWidget {
  final OrderDeliveryStatus current;
  const DeliveryTimeline({super.key, required this.current});

  IconData _icon(OrderDeliveryStatus s) {
    switch (s) {
      case OrderDeliveryStatus.placed:
        return Iconsax.receipt_1;
      case OrderDeliveryStatus.confirmed:
        return Iconsax.tick_square;
      case OrderDeliveryStatus.shipped:
        return Iconsax.truck;
      case OrderDeliveryStatus.delivered:
        return Iconsax.box_tick;
      default:
        return Iconsax.info_circle;
    }
  }

  @override
  Widget build(BuildContext context) {

    if (current == OrderDeliveryStatus.cancelled ||
        current == OrderDeliveryStatus.returned) {
      final isCancel = current == OrderDeliveryStatus.cancelled;
      return Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.dangerSoft,
          borderRadius: AppSpacing.brMd,
        ),
        child: Row(
          children: [
            const Icon(Iconsax.close_circle,
                color: AppColors.danger, size: 20),
            const SizedBox(width: AppSpacing.sm),
            Text(
              isCancel ? "This order was cancelled" : "This order was returned",
              style: const TextStyle(
                  color: AppColors.danger, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    }

    final currentIndex = kDeliveryJourney.indexOf(current);

    return Column(
      children: List.generate(kDeliveryJourney.length, (i) {
        final stage = kDeliveryJourney[i];
        final done = i <= currentIndex;
        final isLast = i == kDeliveryJourney.length - 1;
        final active = i == currentIndex;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      color: done
                          ? AppColors.primary
                          : AppColors.surfaceAlt(context),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: done
                            ? AppColors.primary
                            : AppColors.border(context),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      _icon(stage),
                      size: 18,
                      color: done
                          ? AppColors.textOnPrimary
                          : AppColors.textMuted(context),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: i < currentIndex
                            ? AppColors.primary
                            : AppColors.border(context),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.only(top: 7, bottom: AppSpacing.lg),
                child: Text(
                  deliveryStatusLabel(stage),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: done
                        ? AppColors.textPrimary(context)
                        : AppColors.textMuted(context),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}