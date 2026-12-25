import 'package:cloud_firestore/cloud_firestore.dart';
import '../../customer_app/features/orders/models/orders_model.dart';
import '../models/customer_entry.dart';

List<CustomerEntry> mergeCustomers(
    QuerySnapshot<Map<String, dynamic>> users,
    List<OrderModel> orders,
    ) {
  final byPhone = <String, CustomerEntry>{};
  final byUserId = <String, CustomerEntry>{};

  for (final doc in users.docs) {
    final data = doc.data();
    final phone = (data['PhoneNumber'] ?? '').toString().trim();
    final entry = CustomerEntry(
      phone: phone,
      fullName: (data['FullName'] ?? '').toString(),
      email: (data['Email'] ?? '').toString(),
      isRegistered: true,
      userId: doc.id,
    );
    byUserId[doc.id] = entry;
    if (phone.isNotEmpty) byPhone[phone] = entry;
  }

  for (final order in orders) {
    final phone = order.phone.trim();
    var entry = byUserId[order.userId.trim()] ?? byPhone[phone];
    if (entry == null) {
      if (phone.isEmpty) continue;
      entry = byPhone[phone] = CustomerEntry(
        phone: phone,
        fullName: order.fullName,
      );
    }
    entry.orderCount++;
    if (!order.isCancelledOrReturned) {
      entry.totalSpent += order.totalAmount;
    }
    if (entry.city.isEmpty) entry.city = order.city;
    if (entry.fullName.isEmpty) entry.fullName = order.fullName;
    if (entry.lastOrder == null || order.createdAt.isAfter(entry.lastOrder!)) {
      entry.lastOrder = order.createdAt;
    }
  }

  return <CustomerEntry>{...byUserId.values, ...byPhone.values}.toList();
}
