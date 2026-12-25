import 'package:flutter/material.dart';

import '../../controller/analytics_controller.dart';
import './dashboard_card.dart';

class TopProducts extends StatelessWidget {
  const TopProducts({super.key, required this.analytics});

  final AnalyticsController analytics;

  @override
  Widget build(BuildContext context) {
    final top = analytics.productReport().take(5);
    return DashboardCard(
      title: 'Top Products',
      children: [
        if (top.isEmpty) const Text('No sales yet.'),
        for (final p in top)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(child: Text(p.title, overflow: TextOverflow.ellipsis)),
                Text('${p.units} sold'),
              ],
            ),
          ),
      ],
    );
  }
}
