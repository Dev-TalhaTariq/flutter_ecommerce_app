import 'package:flutter/material.dart';

import './theme/admin_theme.dart';

class AdminScope extends StatelessWidget {
  final Widget child;
  const AdminScope({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Theme(data: AdminTheme.theme, child: child);
  }
}
