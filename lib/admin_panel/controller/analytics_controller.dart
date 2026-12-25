import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../customer_app/features/orders/models/orders_model.dart';
import '../../shared/core/firebase/app_firebase.dart';
import '../models/product_sales.dart';
import '../utils/csv_download.dart';

class AnalyticsController extends GetxController {
  static const _reportPageSize = 25;

  final reportSort = ReportSort.revenueHigh.obs;
  final currentReportPage = 1.obs;
  List<OrderModel> recentOrders = const [];
  int totalOrders = 0;
  bool isLoading = true;
  String? loadError;

  double _revenue = 0;
  int _pending = 0;
  int _fulfilled = 0;
  int _unitsSold = 0;
  List<ProductSales> _sales = const [];
  List<ProductSales>? _sortedSales;
  ReportSort? _sortedBy;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _ordersSubscription;

  @override
  void onInit() {
    super.onInit();
    _listenOrders();
  }

  void retry() => _listenOrders();

  void _listenOrders() {
    _ordersSubscription?.cancel();
    isLoading = true;
    loadError = null;
    update();
    _ordersSubscription = AppFirebase.db
        .collection('Orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen(
          _setOrders,
          onError: (Object error) {
            debugPrint('Failed to load admin analytics orders: $error');
            loadError = 'Could not load orders.';
            isLoading = false;
            update();
          },
        );
  }

  @override
  void onClose() {
    _ordersSubscription?.cancel();
    super.onClose();
  }

  void _setOrders(QuerySnapshot<Map<String, dynamic>> snapshot) {
    totalOrders = snapshot.docs.length;
    final latest = <OrderModel>[];
    final salesByTitle = <String, ProductSales>{};
    _revenue = 0;
    _pending = 0;
    _fulfilled = 0;

    for (var index = 0; index < snapshot.docs.length; index++) {
      final doc = snapshot.docs[index];
      final order = OrderModel.fromMap({...doc.data(), 'orderId': doc.id});
      if (index < 5) latest.add(order);
      if (order.isCancelledOrReturned) continue;

      _revenue += order.totalAmount;
      if (order.fulfillmentStatus) {
        _fulfilled++;
      } else {
        _pending++;
      }
      for (final item in order.items) {
        final title = item['title']?.toString() ?? 'Unknown';
        final quantity = num.tryParse('${item['quantity']}')?.toInt() ?? 0;
        final price = num.tryParse('${item['price']}')?.toDouble() ?? 0;
        final product = salesByTitle.putIfAbsent(
          title,
          () => ProductSales(title),
        );
        product.units += quantity;
        product.revenue += price * quantity;
      }
    }

    recentOrders = List.unmodifiable(latest);
    _sales = List.unmodifiable(salesByTitle.values);
    _unitsSold = _sales.fold(0, (sum, product) => sum + product.units);
    _sortedSales = null;
    currentReportPage.value = 1;
    loadError = null;
    isLoading = false;
    update();
  }

  int get pendingCount => _pending;

  double get totalRevenue => _revenue;

  int get fulfilledCount => _fulfilled;

  int get totalUnitsSold => _unitsSold;

  int get reportPageCount {
    final pages = (_sales.length + _reportPageSize - 1) ~/ _reportPageSize;
    return pages == 0 ? 1 : pages;
  }

  List<ProductSales> get currentPageProducts {
    final start = (currentReportPage.value - 1) * _reportPageSize;
    return productReport()
        .skip(start)
        .take(_reportPageSize)
        .toList(growable: false);
  }

  void setReportSort(ReportSort sort) {
    if (reportSort.value == sort) return;
    reportSort.value = sort;
    _sortedSales = null;
    currentReportPage.value = 1;
  }

  void previousReportPage() {
    if (currentReportPage.value > 1) currentReportPage.value--;
  }

  void nextReportPage() {
    if (currentReportPage.value < reportPageCount) {
      currentReportPage.value++;
    }
  }

  List<ProductSales> productReport() {
    if (_sortedSales != null && _sortedBy == reportSort.value) {
      return _sortedSales!;
    }

    final sorted = List<ProductSales>.of(_sales);
    switch (reportSort.value) {
      case ReportSort.unitsHigh:
        sorted.sort((a, b) => b.units.compareTo(a.units));
      case ReportSort.revenueHigh:
        sorted.sort((a, b) => b.revenue.compareTo(a.revenue));
      case ReportSort.nameAZ:
        sorted.sort(
          (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
    }
    _sortedBy = reportSort.value;
    return _sortedSales = sorted;
  }

  void exportReport() {
    downloadCsv('Sales_Report_${DateTime.now().millisecondsSinceEpoch}.csv', [
      ['Product', 'Units Sold', 'Revenue (Rs.)', 'Avg Price (Rs.)'],
      for (final p in productReport())
        [
          p.title,
          p.units,
          p.revenue.toStringAsFixed(0),
          p.avgPrice.toStringAsFixed(0),
        ],
    ]);
  }
}
