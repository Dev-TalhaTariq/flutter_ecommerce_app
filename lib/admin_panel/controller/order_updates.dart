import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../customer_app/features/orders/models/orders_model.dart';

mixin OrderUpdates on GetxController {
  FirebaseFirestore get db;
  CollectionReference<Map<String, dynamic>> get ordersRef;

  final selectedOrderIds = <String>[].obs;
  final selectedOrderForDetails = Rxn<OrderModel>();

  Future<void> toggleFulfillment(String orderId, bool currentStatus) async {
    final ok = await _save(
          () => ordersRef.doc(orderId).update({
        'fulfillmentStatus': !currentStatus,
      }),
      'Could not update order fulfillment status.',
    );
    if (ok) {
      _patch(orderId, (o) => o.copyWith(fulfillmentStatus: !currentStatus));
    }
  }

  Future<void> updateBulkStatus(bool newStatus) async {
    if (selectedOrderIds.isEmpty) return;
    final batch = db.batch();
    for (final id in selectedOrderIds) {
      batch.update(ordersRef.doc(id), {'fulfillmentStatus': newStatus});
    }
    if (await _save(batch.commit, 'Could not update selected orders.')) {
      selectedOrderIds.clear();
    }
  }

  Future<void> updateDeliveryStatus(
      String orderId,
      OrderDeliveryStatus status,
      ) async {
    final ok = await _save(
          () => ordersRef.doc(orderId).update({
        'deliveryStatus': deliveryStatusToString(status),
      }),
      'Could not update delivery status.',
    );
    if (!ok) return;
    _patch(orderId, (o) => o.copyWith(deliveryStatus: status));
    _toast('Updated', 'Delivery status: ${deliveryStatusLabel(status)}');
  }

  Future<void> updateTracking(
      String orderId,
      String courierName,
      String trackingNumber,
      ) async {
    final courier = courierName.trim();
    final tracking = trackingNumber.trim();
    final ok = await _save(
          () => ordersRef.doc(orderId).update({
        'courierName': courier,
        'trackingNumber': tracking,
      }),
      'Could not save tracking info.',
    );
    if (!ok) return;
    _patch(
      orderId,
          (o) => o.copyWith(courierName: courier, trackingNumber: tracking),
    );
    _toast('Saved', 'Tracking info updated.');
  }

  void selectOrder(OrderModel order) => selectedOrderForDetails.value = order;

  void clearSelection() => selectedOrderForDetails.value = null;

  Future<bool> _save(Future<void> Function() write, String error) async {
    try {
      await write();
      return true;
    } on FirebaseException {
      _toast('Error', error);
      return false;
    }
  }

  void _patch(String id, OrderModel Function(OrderModel) change) {
    final selected = selectedOrderForDetails.value;
    if (selected?.orderId == id) {
      selectedOrderForDetails.value = change(selected!);
    }
  }

  void _toast(String title, String message) =>
      Get.snackbar(title, message, snackPosition: SnackPosition.BOTTOM);
}