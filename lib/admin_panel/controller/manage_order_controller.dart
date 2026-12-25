import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../shared/constants/firestore_keys.dart';
import '../../customer_app/features/orders/models/orders_model.dart';
import '../../shared/core/firebase/app_firebase.dart';
import '../utils/order_filter.dart';
import './order_updates.dart';
import './orders_csv_exporter.dart';

enum OrderSort { newest, oldest, amountHigh, amountLow, nameAZ }

class AdminOrderController extends GetxController with OrderUpdates {
  AdminOrderController({FirebaseFirestore? firestore})
      : db = firestore ?? AppFirebase.db;

  @override
  final FirebaseFirestore db;

  @override
  CollectionReference<Map<String, dynamic>> get ordersRef =>
      db.collection(FirestoreKeys.orders);

  final searchQuery = ''.obs;
  final filterStatus = 'All'.obs;
  final sortBy = OrderSort.newest.obs;
  final currentPage = 1.obs;
  final itemsPerPage = 10.obs;

  final visibleOrders = <OrderModel>[].obs;
  final isLoading = true.obs;
  final hasError = false.obs;

  List<OrderModel> _all = [];
  StreamSubscription? _sub;

  @override
  void onInit() {
    super.onInit();
    listenOrders();
    debounce(
      searchQuery,
          (_) => _refilter(),
      time: const Duration(milliseconds: 400),
    );
    everAll([filterStatus, sortBy], (_) => _refilter());
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }

  void listenOrders() {
    isLoading.value = true;
    hasError.value = false;
    _sub?.cancel();
    _sub = ordersRef
        .orderBy(FirestoreKeys.createdAt, descending: true)
        .snapshots()
        .listen(
          (snap) {
        _all = snap.docs
            .map((d) => OrderModel.fromMap({...d.data(), 'orderId': d.id}))
            .toList();
        _apply();
        isLoading.value = false;
      },
      onError: (Object _) {
        hasError.value = true;
        isLoading.value = false;
      },
    );
  }

  void resetFilters() {
    searchQuery.value = '';
    filterStatus.value = 'All';
    _refilter();
  }

  void _refilter() {
    currentPage.value = 1;
    selectedOrderIds.clear();
    _apply();
  }

  void _apply() {
    final openId = selectedOrderForDetails.value?.orderId;
    final fresh = _all.firstWhereOrNull((o) => o.orderId == openId);
    if (fresh != null) selectedOrderForDetails.value = fresh;
    visibleOrders.assignAll(
      filterOrders(_all, searchQuery.value, filterStatus.value, sortBy.value),
    );
    final ids = visibleOrders.map((o) => o.orderId).toSet();
    selectedOrderIds.removeWhere((id) => !ids.contains(id));
    final last = getTotalPages(visibleOrders.length);
    if (last > 0 && currentPage.value > last) currentPage.value = last;
  }

  bool get isDownloadEnabled => selectedOrderIds.isNotEmpty;

  void toggleSelection(String id) {
    if (id.isEmpty) return;
    if (!selectedOrderIds.remove(id)) selectedOrderIds.add(id);
  }

  bool areAllSelected(List<OrderModel> orders) =>
      orders.isNotEmpty &&
          orders.every((o) => selectedOrderIds.contains(o.orderId));

  void toggleSelectAll(List<OrderModel> orders) {
    final ids = orders.map((o) => o.orderId).toSet();
    if (areAllSelected(orders)) {
      selectedOrderIds.removeWhere(ids.contains);
    } else {
      selectedOrderIds.addAll(
        ids.where((id) => !selectedOrderIds.contains(id)),
      );
    }
  }

  Future<void> exportCSV(List<OrderModel> allOrders) async {
    final selected = allOrders
        .where((o) => selectedOrderIds.contains(o.orderId))
        .toList();
    if (selected.isEmpty) {
      Get.snackbar('No Data', 'No selected orders match the current filters.');
      return;
    }
    if (await OrdersCsvExporter.export(selected)) selectedOrderIds.clear();
  }

  List<OrderModel> getPaginatedOrders(List<OrderModel> all) {
    final size = itemsPerPage.value;
    if (size <= 0 || all.isEmpty) return const [];
    final page = currentPage.value.clamp(1, getTotalPages(all.length));
    final start = (page - 1) * size;
    return all.sublist(start, (start + size).clamp(0, all.length));
  }

  void nextPage(int totalItems) {
    if (currentPage.value < getTotalPages(totalItems)) {
      currentPage.value++;
      selectedOrderIds.clear();
    }
  }

  void previousPage() {
    if (currentPage.value > 1) {
      currentPage.value--;
      selectedOrderIds.clear();
    }
  }

  int getTotalPages(int totalItems) {
    final size = itemsPerPage.value;
    if (totalItems <= 0 || size <= 0) return 0;
    return (totalItems / size).ceil();
  }
}
