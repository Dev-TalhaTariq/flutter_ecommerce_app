import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';
import '../../models/address_model.dart';

class AddressCard extends StatelessWidget {
  final AddressModel address;
  final bool selectable;
  final bool selected;
  final VoidCallback? onSelect;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onSetDefault;

  const AddressCard({
    super.key,
    required this.address,
    this.selectable = false,
    this.selected = false,
    this.onSelect,
    this.onEdit,
    this.onDelete,
    this.onSetDefault,
  });

  bool get _showActions =>
      !selectable && (onEdit != null || onDelete != null || onSetDefault != null);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final secondary = AppColors.textSecondary(context);
    final highlight = selected && selectable;

    return GestureDetector(
      onTap: selectable ? onSelect : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: AppSpacing.brLg,
          border: Border.all(
            color: highlight ? AppColors.primary : AppColors.border(context),
            width: highlight ? 1.6 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (selectable) ...[
                  Icon(
                    selected ? Iconsax.tick_circle : Iconsax.record_circle,
                    color:
                    selected ? AppColors.primary : AppColors.textMuted(context),
                    size: 22,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          address.label.isEmpty ? "Address" : address.label,
                          style: textTheme.titleMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (address.isDefault) ...[
                        const SizedBox(width: AppSpacing.sm),
                        const _DefaultBadge(),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              address.fullName,
              style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              address.formatted,
              style: textTheme.bodySmall?.copyWith(color: secondary),
            ),
            if (address.phone.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  address.phone,
                  style: textTheme.bodySmall?.copyWith(color: secondary),
                ),
              ),
            if (_showActions)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Row(
                  children: [
                    if (!address.isDefault && onSetDefault != null)
                      _CardAction(
                        icon: Iconsax.tick_square,
                        label: "Set default",
                        onTap: onSetDefault!,
                      ),
                    if (onEdit != null)
                      _CardAction(
                        icon: Iconsax.edit_2,
                        label: "Edit",
                        onTap: onEdit!,
                      ),
                    if (onDelete != null)
                      _CardAction(
                        icon: Iconsax.trash,
                        label: "Delete",
                        onTap: onDelete!,
                        danger: true,
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CardAction extends StatelessWidget {
  const _CardAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? AppColors.danger : AppColors.textSecondary(context);

    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brSm,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: color, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DefaultBadge extends StatelessWidget {
  const _DefaultBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: AppSpacing.brPill,
      ),
      child: const Text(
        "Default",
        style: TextStyle(
          color: AppColors.primaryDark,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}