import '../../customer_app/features/orders/models/orders_model.dart';
import '../controller/manage_order_controller.dart';

List<OrderModel> filterOrders(
    List<OrderModel> all,
    String query,
    String status,
    OrderSort sort,
    ) {
  final q = query.trim().toLowerCase();
  final list = all.where((o) {
    final matchesQuery =
        o.orderId.toLowerCase().contains(q) ||
            o.fullName.toLowerCase().contains(q);
    final matchesStatus = switch (status) {
      'Unfulfilled' => !o.fulfillmentStatus && !o.isCancelledOrReturned,
      'Fulfilled' => o.fulfillmentStatus,
      _ => true,
    };
    return matchesQuery && matchesStatus;
  }).toList();

  list.sort(
        (a, b) => switch (sort) {
      OrderSort.newest => b.createdAt.compareTo(a.createdAt),
      OrderSort.oldest => a.createdAt.compareTo(b.createdAt),
      OrderSort.amountHigh => b.totalAmount.compareTo(a.totalAmount),
      OrderSort.amountLow => a.totalAmount.compareTo(b.totalAmount),
      OrderSort.nameAZ => a.fullName.toLowerCase().compareTo(
        b.fullName.toLowerCase(),
      ),
    },
  );
  return list;
}
