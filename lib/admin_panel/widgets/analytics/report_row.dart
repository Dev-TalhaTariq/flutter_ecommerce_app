import 'package:flutter/material.dart';
import '../../../shared/constants/app_spacing.dart';
import '../../core/theme/admin_colors.dart';

class ReportRow extends StatelessWidget {
  const ReportRow({super.key, required this.cells, this.isHeader = false});

  final List<String> cells;
  final bool isHeader;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isHeader ? AdminColors.surfaceAlt : null,
        border: const Border(bottom: BorderSide(color: AdminColors.border)),
      ),
      child: Row(
        children: [
          for (var i = 0; i < cells.length; i++)
            Expanded(
              flex: i == 0 ? 4 : 2,
              child: Text(
                cells[i],
                style: TextStyle(
                  fontWeight: isHeader ? FontWeight.w700 : FontWeight.w500,
                  color: AdminColors.textPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
