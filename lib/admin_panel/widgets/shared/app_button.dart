import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';

enum _ButtonKind { primary, outline }

class AppButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final _ButtonKind _kind;
  final EdgeInsets padding;

  const AppButton.primary({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.isLoading = false,
    this.padding =
    const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 16),
  }) : _kind = _ButtonKind.primary;

  const AppButton.outline({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.isLoading = false,
    this.padding =
    const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 14),
  }) : _kind = _ButtonKind.outline;

  bool get _enabled => onPressed != null && !isLoading;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final isPrimary = widget._kind == _ButtonKind.primary;
    final enabled = widget._enabled;

    Color bg;
    Color fg;
    Color borderColor;

    if (isPrimary) {
      bg = !enabled
          ? AdminColors.border
          : (_hovering ? AdminColors.accentHover : AdminColors.accent);
      fg = enabled ? AdminColors.textOnAccent : AdminColors.textMuted;
      borderColor = bg;
    } else {
      bg = _hovering && enabled ? AdminColors.accentSoft : Colors.transparent;
      fg = enabled ? AdminColors.accent : AdminColors.textMuted;
      borderColor = enabled ? AdminColors.accent : AdminColors.border;
    }

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(
            0, _hovering && enabled && isPrimary ? -2 : 0, 0),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: AppSpacing.brMd,
          border: Border.all(color: borderColor, width: 1.4),
          boxShadow:
          _hovering && enabled && isPrimary ? AdminColors.hoverShadow : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: AppSpacing.brMd,
            onTap: widget.onPressed,
            child: Padding(
              padding: widget.padding,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.isLoading)
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: fg),
                    )
                  else ...[
                    if (widget.icon != null) ...[
                      Icon(widget.icon, size: 18, color: fg),
                      const SizedBox(width: AppSpacing.xs),
                    ],
                    Text(
                      widget.label,
                      style: TextStyle(
                          color: fg,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}