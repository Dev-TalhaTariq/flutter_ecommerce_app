import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/admin_panel/controller/orders_csv_formatter.dart';
import 'package:new_ecommerce_app/customer_app/features/orders/models/orders_model.dart';

void main() {
  test('formats selected orders and protects formula-like text', () {
    final order = OrderModel(
      orderId: 'order-1',
      userId: 'customer-1',
      fullName: '=HYPERLINK("https://example.com")',
      phone: '03000000000',
      city: 'Lahore',
      address: 'Street 1, Lahore',
      totalAmount: 1200,
      items: [
        {'title': '+Formula', 'quantity': 2, 'isBundle': true},
      ],
      createdAt: DateTime(2026, 12, 21, 12, 30),
    );

    final csvText = OrdersCsvFormatter.encode([order]);

    expect(csvText, startsWith('\uFEFFOrder ID,'));
    expect(csvText, contains('\'=HYPERLINK'));
    expect(csvText, contains("'+Formula"));
    expect(csvText, contains('[BUNDLE]'));
    expect(csvText, contains('2026-12-21 12:30:00'));
  });
}
