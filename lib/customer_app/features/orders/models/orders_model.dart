import 'package:cloud_firestore/cloud_firestore.dart';

enum OrderDeliveryStatus {
  placed,
  confirmed,
  shipped,
  delivered,
  cancelled,
  returned,
}

OrderDeliveryStatus deliveryStatusFromString(String? value) {
  switch (value?.trim().toLowerCase()) {
    case 'confirmed':
      return OrderDeliveryStatus.confirmed;
    case 'shipped':
      return OrderDeliveryStatus.shipped;
    case 'delivered':
      return OrderDeliveryStatus.delivered;
    case 'cancelled':
      return OrderDeliveryStatus.cancelled;
    case 'returned':
      return OrderDeliveryStatus.returned;
    case 'placed':
    default:
      return OrderDeliveryStatus.placed;
  }
}

String deliveryStatusToString(OrderDeliveryStatus status) => status.name;

String deliveryStatusLabel(OrderDeliveryStatus status) {
  switch (status) {
    case OrderDeliveryStatus.placed:
      return 'Order Placed';
    case OrderDeliveryStatus.confirmed:
      return 'Confirmed';
    case OrderDeliveryStatus.shipped:
      return 'Shipped';
    case OrderDeliveryStatus.delivered:
      return 'Delivered';
    case OrderDeliveryStatus.cancelled:
      return 'Cancelled';
    case OrderDeliveryStatus.returned:
      return 'Returned';
  }
}

const List<OrderDeliveryStatus> kDeliveryJourney = [
  OrderDeliveryStatus.placed,
  OrderDeliveryStatus.confirmed,
  OrderDeliveryStatus.shipped,
  OrderDeliveryStatus.delivered,
];

class OrderModel {
  final String orderId;
  final String userId;
  final String fullName;
  final String phone;
  final String city;
  final String address;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
  final bool fulfillmentStatus;
  final OrderDeliveryStatus deliveryStatus;
  final String trackingNumber;
  final String courierName;
  final DateTime createdAt;
  final bool isViewed;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.address,
    required this.totalAmount,
    required this.items,
    this.fulfillmentStatus = false,
    this.deliveryStatus = OrderDeliveryStatus.placed,
    this.trackingNumber = '',
    this.courierName = '',
    required this.createdAt,
    this.isViewed = false,
  });

  int get itemCount => items.length;

  bool get isCancelledOrReturned =>
      deliveryStatus == OrderDeliveryStatus.cancelled ||
      deliveryStatus == OrderDeliveryStatus.returned;

  OrderModel copyWith({
    bool? fulfillmentStatus,
    OrderDeliveryStatus? deliveryStatus,
    String? trackingNumber,
    String? courierName,
  }) {
    return OrderModel(
      orderId: orderId,
      userId: userId,
      fullName: fullName,
      phone: phone,
      city: city,
      address: address,
      items: items,
      totalAmount: totalAmount,
      fulfillmentStatus: fulfillmentStatus ?? this.fulfillmentStatus,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      courierName: courierName ?? this.courierName,
      createdAt: createdAt,
      isViewed: isViewed,
    );
  }

  factory OrderModel.fromMap(Map<String, dynamic> data) {
    final deliveryStatus = data['deliveryStatus'];
    final legacyStatus = data['status'];
    final statusValue = deliveryStatus is String
        ? deliveryStatus
        : _legacyStatus(legacyStatus);

    return OrderModel(
      orderId: _stringValue(data['orderId']),
      userId: _stringValue(data['userId']),
      fullName: _stringValue(data['fullName']),
      phone: _stringValue(data['phone']),
      city: _stringValue(data['city']),
      address: _stringValue(data['address']),
      totalAmount: _numberValue(data['totalAmount']),
      items: _itemsValue(data['items']),
      fulfillmentStatus: data['fulfillmentStatus'] == true,
      deliveryStatus: deliveryStatusFromString(statusValue),
      trackingNumber: _stringValue(data['trackingNumber']),
      courierName: _stringValue(data['courierName']),
      isViewed: data['isViewed'] == true,
      createdAt: _dateValue(data['createdAt']),
    );
  }

  static String _stringValue(Object? value) => value?.toString() ?? '';

  static double _numberValue(Object? value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0;
    return 0;
  }

  static List<Map<String, dynamic>> _itemsValue(Object? value) {
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((item) {
          return <String, dynamic>{
            for (final entry in item.entries)
              if (entry.key is String) entry.key as String: entry.value,
          };
        })
        .toList(growable: false);
  }

  static DateTime _dateValue(Object? value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }

  static String _legacyStatus(Object? value) {
    if (value is! String) return 'placed';
    final status = value.toLowerCase();
    if (status.contains('deliver')) return 'delivered';
    if (status.contains('ship')) return 'shipped';
    if (status.contains('confirm')) return 'confirmed';
    if (status.contains('cancel')) return 'cancelled';
    if (status.contains('return')) return 'returned';
    return 'placed';
  }
}
