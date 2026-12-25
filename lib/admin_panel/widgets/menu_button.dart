import 'package:flutter/material.dart';
import '../core/theme/admin_colors.dart';

class MenuButton extends StatelessWidget {
  const MenuButton({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.selected = false,
    this.color,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool selected;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        leading: Icon(icon, size: 20),
        title: Text(title),
        selected: selected,
        selectedColor: AdminColors.accent,
        selectedTileColor: AdminColors.accentSoft,
        iconColor: color,
        textColor: color,
        onTap: onTap,
      ),
    );
  }
}
