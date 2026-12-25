import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';

class StatusBadge extends StatefulWidget {
  final bool isFulfilled;
  final VoidCallback? onTap;
  final bool compact;

  const StatusBadge({
    super.key,
    required this.isFulfilled,
    this.onTap,
    this.compact = false,
  });

  @override
  State<StatusBadge> createState() => _StatusBadgeState();
}

class _StatusBadgeState extends State<StatusBadge> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final fulfilled = widget.isFulfilled;
    final clickable = widget.onTap != null;

    final fg = fulfilled ? AdminColors.success : AdminColors.warning;
    final bg = fulfilled ? AdminColors.successSoft : AdminColors.warningSoft;

    return MouseRegion(
      cursor: clickable ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? AppSpacing.sm : AppSpacing.md,
            vertical: widget.compact ? 6 : 9,
          ),
          decoration: BoxDecoration(
            color: _hovering && clickable ? fg.withValues(alpha: 0.18) : bg,
            borderRadius: AppSpacing.brPill,
            border: Border.all(color: fg.withValues(alpha: 0.4)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  fulfilled ? Icons.check_circle : Icons.access_time_filled,
                  key: ValueKey(fulfilled),
                  size: 14,
                  color: fg,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                fulfilled ? "Fulfilled" : "Unfulfilled",
                style: TextStyle(
                  color: fg,
                  fontWeight: FontWeight.w700,
                  fontSize: widget.compact ? 10.5 : 11.5,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}