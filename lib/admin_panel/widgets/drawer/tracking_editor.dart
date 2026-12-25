import 'package:flutter/material.dart';
import '../../../customer_app/features/orders/models/orders_model.dart';
import '../../controller/manage_order_controller.dart';

class TrackingEditor extends StatefulWidget {
  const TrackingEditor({super.key, required this.order, required this.c});

  final OrderModel order;
  final AdminOrderController c;

  @override
  State<TrackingEditor> createState() => _TrackingEditorState();
}

class _TrackingEditorState extends State<TrackingEditor> {
  late final _courier = TextEditingController(text: widget.order.courierName);
  late final _tracking = TextEditingController(
    text: widget.order.trackingNumber,
  );

  @override
  void dispose() {
    _courier.dispose();
    _tracking.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _courier,
          decoration: const InputDecoration(
            hintText: 'Courier (e.g. TCS, Leopards)',
          ),
        ),
        TextField(
          controller: _tracking,
          decoration: const InputDecoration(hintText: 'Tracking number'),
        ),
        TextButton(
          onPressed: () => widget.c.updateTracking(
            widget.order.orderId,
            _courier.text,
            _tracking.text,
          ),
          child: const Text('Save Tracking'),
        ),
      ],
    );
  }
}
