import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';

class ImagePickerBox extends StatefulWidget {
  final Uint8List? bytes;
  final String? networkUrl;
  final VoidCallback onPick;
  final VoidCallback? onRemove;
  final double size;

  const ImagePickerBox({
    super.key,
    this.bytes,
    this.networkUrl,
    required this.onPick,
    this.onRemove,
    this.size = 90,
  });

  @override
  State<ImagePickerBox> createState() => _ImagePickerBoxState();
}

class _ImagePickerBoxState extends State<ImagePickerBox> {
  bool _hovering = false;

  bool get _hasImage =>
      widget.bytes != null ||
      (widget.networkUrl != null && widget.networkUrl!.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          GestureDetector(
            onTap: widget.onPick,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              height: widget.size,
              width: widget.size,
              decoration: BoxDecoration(
                color: AdminColors.surfaceAlt,
                borderRadius: AppSpacing.brMd,
                border: Border.all(
                  color: _hovering ? AdminColors.accent : AdminColors.border,
                  width: _hovering ? 1.6 : 1.2,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: _buildContent(),
            ),
          ),
          if (_hasImage && widget.onRemove != null)
            Positioned(
              top: -8,
              right: -8,
              child: GestureDetector(
                onTap: widget.onRemove,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: AdminColors.surface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.cancel,
                    color: AdminColors.danger,
                    size: 20,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (widget.bytes != null) {
      return Image.memory(
        widget.bytes!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) =>
            const Icon(Icons.broken_image, color: AdminColors.textMuted),
      );
    }
    if (widget.networkUrl != null && widget.networkUrl!.isNotEmpty) {
      return Image.network(
        widget.networkUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) =>
            const Icon(Icons.broken_image, color: AdminColors.textMuted),
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Iconsax.gallery_add,
          color: _hovering ? AdminColors.accent : AdminColors.textMuted,
          size: 22,
        ),
        const SizedBox(height: 4),
        const Text(
          "Upload",
          style: TextStyle(fontSize: 10, color: AdminColors.textMuted),
        ),
      ],
    );
  }
}
