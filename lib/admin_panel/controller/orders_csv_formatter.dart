import 'package:csv/csv.dart';

import '../../customer_app/features/orders/models/orders_model.dart';

class OrdersCsvFormatter {
  OrdersCsvFormatter._();

  static const _headers = <String>[
    'Order ID',
    'Full Name',
    'Phone',
    'Address',
    'City',
    'Items Summary',
    'Total Amount',
    'Customer ID',
    'Created At',
  ];

  static String encode(List<OrderModel> orders) {
    final rows = <List<dynamic>>[
      _headers,
      for (final order in orders) _orderRow(order),
    ];
    return '\uFEFF${csv.encode(rows)}';
  }

  static List<dynamic> _orderRow(OrderModel order) {
    return [
      _safe(order.orderId),
      _safe(order.fullName),
      _safe(order.phone),
      _safe(order.address),
      _safe(order.city),
      _safe(_itemsSummary(order.items)),
      order.totalAmount,
      _safe(order.userId),
      _formatDate(order.createdAt),
    ];
  }

  static String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    final second = date.second.toString().padLeft(2, '0');
    return '$year-$month-$day $hour:$minute:$second';
  }

  static String _itemsSummary(List<Map<String, dynamic>> items) {
    return items
        .map((item) {
          final title = item['title']?.toString() ?? 'No Title';
          final quantity = item['quantity']?.toString() ?? '0';
          final bundleTag = item['isBundle'] == true ? ' [BUNDLE]' : '';
          return '$title (x$quantity)$bundleTag';
        })
        .join(' | ');
  }

  static String _safe(String value) {
    final startsWithFormula = RegExp(r'^\s*[=+\-@]').hasMatch(value);
    final startsWithControl = value.startsWith('\t') || value.startsWith('\r');
    return startsWithFormula || startsWithControl ? "'$value" : value;
  }
}
