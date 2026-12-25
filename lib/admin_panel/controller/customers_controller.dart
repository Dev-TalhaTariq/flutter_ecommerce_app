import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as rx;
import '../../shared/constants/firestore_keys.dart';
import '../../customer_app/features/orders/models/orders_model.dart';
import '../../shared/core/firebase/app_firebase.dart';
import '../models/customer_entry.dart';
import '../utils/customer_merger.dart';
export '../models/customer_entry.dart';

class CustomersController extends GetxController {
  final searchQuery = ''.obs;
  final sortBy = CustomerSort.topSpender.obs;
  final selectedCustomer = Rxn<CustomerEntry>();

  late final Stream<List<CustomerEntry>> customersStream;

  @override
  void onInit() {
    super.onInit();
    customersStream = rx.Rx.combineLatest2(
      AppFirebase.db.collection('Users').snapshots(),
      _ordersStream(),
      mergeCustomers,
    );
  }

  Stream<List<OrderModel>> _ordersStream() => AppFirebase.db
      .collection(FirestoreKeys.orders)
      .orderBy(FirestoreKeys.createdAt, descending: true)
      .snapshots()
      .map(
        (snap) => snap.docs
        .map((d) => OrderModel.fromMap({...d.data(), 'orderId': d.id}))
        .toList(),
  );

  Stream<List<OrderModel>> ordersForCustomer(CustomerEntry customer) {
    final uid = customer.userId ?? '';
    return _ordersStream().map(
          (orders) => orders.where((o) {
        if (uid.isNotEmpty && o.userId.trim() == uid) return true;
        return customer.phone.isNotEmpty && o.phone.trim() == customer.phone;
      }).toList(),
    );
  }

  List<CustomerEntry> filterAndSort(List<CustomerEntry> all) {
    final q = searchQuery.value.trim().toLowerCase();
    final list = all
        .where(
          (c) => '${c.fullName} ${c.phone} ${c.email} ${c.city}'
          .toLowerCase()
          .contains(q),
    )
        .toList();

    final oldest = DateTime(2000);
    list.sort((a, b) {
      if (a.isRegistered != b.isRegistered) return a.isRegistered ? -1 : 1;
      return switch (sortBy.value) {
        CustomerSort.topSpender => b.totalSpent.compareTo(a.totalSpent),
        CustomerSort.mostOrders => b.orderCount.compareTo(a.orderCount),
        CustomerSort.recent => (b.lastOrder ?? oldest).compareTo(
          a.lastOrder ?? oldest,
        ),
        CustomerSort.nameAZ => a.fullName.toLowerCase().compareTo(
          b.fullName.toLowerCase(),
        ),
      };
    });
    return list;
  }
}