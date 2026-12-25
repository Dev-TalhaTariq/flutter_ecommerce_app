import 'package:get/get.dart';
import '../../customer_app/features/orders/models/orders_model.dart';
import '../utils/csv_download.dart';

class OrdersCsvExporter {
  OrdersCsvExporter._();

  static const _headers = [
    'Order ID', 'Full Name', 'Phone', 'Address', 'City', 'Items',
    'Total Amount', 'Fulfilled', 'Delivery Status', 'Courier', 'Tracking',
    'Customer ID', 'Created At',
  ];

  static Future<bool> export(List<OrderModel> orders) async {
    try {
      await downloadCsv(
        'Orders_Export_${DateTime.now().millisecondsSinceEpoch}.csv',
        [_headers, for (final o in orders) _row(o)],
      );
      return true;
    } catch (_) {
      Get.snackbar('Error', 'Could not export orders.');
      return false;
    }
  }

  static List<dynamic> _row(OrderModel o) => [
    o.orderId,
    o.fullName,
    o.phone,
    o.address,
    o.city,
    o.items
        .map(
          (i) =>
      '${i['title'] ?? 'No Title'} (x${i['quantity'] ?? 0})'
          '${i['isBundle'] == true ? ' [BUNDLE]' : ''}',
    )
        .join(' | '),
    o.totalAmount,
    o.fulfillmentStatus ? 'Yes' : 'No',
    deliveryStatusLabel(o.deliveryStatus),
    o.courierName,
    o.trackingNumber,
    o.userId,
    o.createdAt.toString().split('.').first,
  ];
}
