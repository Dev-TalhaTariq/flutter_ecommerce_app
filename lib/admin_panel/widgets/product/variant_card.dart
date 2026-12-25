import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';

import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';
import './image_picker_box.dart';

class VariantCard extends StatelessWidget {
  final int index;
  final int totalCount;
  final List<String> sizeOptions;
  final String selectedSize;
  final ValueChanged<String?> onSizeChanged;

  final Uint8List? imageBytes;
  final String? imageUrl;
  final VoidCallback onPickImage;

  final TextEditingController priceCtrl;
  final TextEditingController oldPriceCtrl;
  final TextEditingController qtyCtrl;

  final bool oldPriceEnabled;
  final ValueChanged<bool> onToggleOldPrice;

  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;
  final VoidCallback onRemove;
  final VoidCallback onFormChanged;

  const VariantCard({
    super.key,
    required this.index,
    required this.totalCount,
    required this.sizeOptions,
    required this.selectedSize,
    required this.onSizeChanged,
    required this.imageBytes,
    required this.imageUrl,
    required this.onPickImage,
    required this.priceCtrl,
    required this.oldPriceCtrl,
    required this.qtyCtrl,
    required this.oldPriceEnabled,
    required this.onToggleOldPrice,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onRemove,
    required this.onFormChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isFirst = index == 0;
    final isLast = index == totalCount - 1;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AdminColors.surface,
        borderRadius: AppSpacing.brMd,
        border: Border.all(color: AdminColors.border),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  _arrow(Iconsax.arrow_up_2, isFirst ? null : onMoveUp),
                  _arrow(Iconsax.arrow_down_1, isLast ? null : onMoveDown),
                ],
              ),
              ImagePickerBox(
                bytes: imageBytes,
                networkUrl: imageUrl,
                onPick: onPickImage,
                size: 70,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  children: [
                    _sizeDropdown(),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Expanded(
                          child: _numField(
                            priceCtrl,
                            "Price",
                            "Rs.",
                            onChanged: onFormChanged,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: _numField(
                            qtyCtrl,
                            "Qty",
                            "",
                            onChanged: onFormChanged,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRemove,
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Iconsax.trash,
                  color: AdminColors.danger,
                  size: 18,
                ),
              ),
            ],
          ),
          const Divider(height: AppSpacing.md),
          Row(
            children: [
              SizedBox(
                height: 24,
                width: 24,
                child: Checkbox(
                  value: oldPriceEnabled,
                  onChanged: (v) => onToggleOldPrice(v ?? false),
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                "Show discount",
                style: TextStyle(
                  fontSize: 12,
                  color: AdminColors.textSecondary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: oldPriceEnabled ? 1.0 : 0.4,
                  child: AbsorbPointer(
                    absorbing: !oldPriceEnabled,
                    child: _numField(
                      oldPriceCtrl,
                      "Old Price",
                      "Rs.",
                      onChanged: onFormChanged,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _arrow(IconData icon, VoidCallback? onTap) {
    return IconButton(
      visualDensity: VisualDensity.compact,
      onPressed: onTap,
      icon: Icon(
        icon,
        size: 18,
        color: onTap == null
            ? AdminColors.textMuted
            : AdminColors.textSecondary,
      ),
    );
  }

  Widget _sizeDropdown() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AdminColors.surfaceAlt,
        borderRadius: AppSpacing.brSm,
        border: Border.all(color: AdminColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: sizeOptions.contains(selectedSize)
              ? selectedSize
              : sizeOptions.first,
          isExpanded: true,
          style: const TextStyle(
            fontSize: 12.5,
            color: AdminColors.textPrimary,
          ),
          items: sizeOptions
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onSizeChanged,
        ),
      ),
    );
  }

  Widget _numField(
    TextEditingController ctrl,
    String label,
    String prefix, {
    required VoidCallback onChanged,
  }) {
    return TextField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (_) => onChanged(),
      style: const TextStyle(fontSize: 12.5),
      decoration: InputDecoration(
        labelText: label,
        prefixText: prefix.isEmpty ? null : "$prefix ",
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: 10,
        ),
      ),
    );
  }
}
