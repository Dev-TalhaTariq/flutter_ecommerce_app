import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../shared/constants/app_colors.dart';
import '../../../../../shared/constants/app_spacing.dart';

class ProfileListTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Future<void> Function(String value)? onSave;
  final VoidCallback? onTap;
  final TextInputType keyboardType;

  const ProfileListTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onSave,
    this.onTap,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<ProfileListTile> createState() => _ProfileListTileState();
}

class _ProfileListTileState extends State<ProfileListTile> {
  late final TextEditingController _textController;
  bool _isEditing = false;

  bool get _isAction => widget.onTap != null;
  bool get _isEditable => widget.onSave != null && !_isAction;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.subtitle);
  }

  @override
  void didUpdateWidget(covariant ProfileListTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isEditing && widget.subtitle != oldWidget.subtitle) {
      _textController.text = widget.subtitle;
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _onPrimaryPressed() {
    if (_isAction) {
      widget.onTap!();
    } else if (_isEditing) {
      _save();
    } else if (_isEditable) {
      _startEditing();
    }
  }

  void _startEditing() {
    _textController.text = widget.subtitle;
    setState(() => _isEditing = true);
  }

  void _save() {
    final value = _textController.text.trim();
    if (value.isNotEmpty && value != widget.subtitle) {
      widget.onSave!(value);
    }
    setState(() => _isEditing = false);
  }

  void _cancel() {
    _textController.text = widget.subtitle;
    setState(() => _isEditing = false);
  }

  IconData get _primaryIcon {
    if (_isAction) return Iconsax.arrow_right_3;
    return _isEditing ? Iconsax.tick_circle : Iconsax.edit_2;
  }

  @override
  Widget build(BuildContext context) {
    final muted = AppColors.textMuted(context);
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: _isAction ? widget.onTap : null,
      borderRadius: AppSpacing.brMd,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Icon(widget.icon, size: 24, color: muted),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: textTheme.bodySmall?.copyWith(color: muted),
                  ),
                  if (_isEditing)
                    TextField(
                      controller: _textController,
                      autofocus: true,
                      keyboardType: widget.keyboardType,
                      style: textTheme.titleMedium,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: UnderlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(vertical: 5),
                      ),
                      onSubmitted: (_) => _save(),
                    )
                  else
                    Text(
                      widget.subtitle.isEmpty ? "—" : widget.subtitle,
                      style: textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            if (_isAction || _isEditable)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isEditing)
                    IconButton(
                      onPressed: _cancel,
                      icon: const Icon(
                        Iconsax.close_circle,
                        size: 20,
                        color: AppColors.danger,
                      ),
                    ),
                  IconButton(
                    onPressed: _onPrimaryPressed,
                    icon: Icon(
                      _primaryIcon,
                      size: _isEditing ? 22 : 18,
                      color: _isEditing ? AppColors.success : muted,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}