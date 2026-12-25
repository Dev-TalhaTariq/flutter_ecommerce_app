import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/customer_app/features/orders/models/orders_model.dart';

void main() {
  group('OrderModel.fromMap', () {
    test('normalizes missing and malformed fields', () {
      final order = OrderModel.fromMap({
        'orderId': 42,
        'totalAmount': '1250.5',
        'items': [
          {'title': 'Product', 'quantity': '2'},
          'invalid item',
        ],
        'fulfillmentStatus': 'true',
        'createdAt': 'not-a-date',
      });

      expect(order.orderId, '42');
      expect(order.totalAmount, 1250.5);
      expect(order.items, hasLength(1));
      expect(order.fulfillmentStatus, isFalse);
      expect(order.createdAt, DateTime.fromMillisecondsSinceEpoch(0));
    });

    test('supports legacy delivery status and immutable updates', () {
      final order = OrderModel.fromMap({
        'status': 'Order Returned',
        'fulfillmentStatus': true,
      });
      final updated = order.copyWith(
        deliveryStatus: OrderDeliveryStatus.shipped,
        trackingNumber: 'TRACK-123',
      );

      expect(order.deliveryStatus, OrderDeliveryStatus.returned);
      expect(updated.deliveryStatus, OrderDeliveryStatus.shipped);
      expect(updated.trackingNumber, 'TRACK-123');
      expect(updated.fulfillmentStatus, isTrue);
    });
  });
}
