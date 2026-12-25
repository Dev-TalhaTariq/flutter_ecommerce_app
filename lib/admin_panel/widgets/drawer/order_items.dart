import 'package:flutter/material.dart';

class OrderItems extends StatelessWidget {
  const OrderItems({super.key, required this.items});

  final List<Map<String, dynamic>> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const Text('No items found in this order.');
    return Column(children: [for (final item in items) _tile(item)]);
  }

  Widget _tile(Map<String, dynamic> item) {
    final image = item['image'];
    final price = num.tryParse('${item['price']}') ?? 0;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: SizedBox.square(
        dimension: 55,
        child: image is String && image.isNotEmpty
            ? Image.network(
          image,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const Icon(Icons.broken_image),
        )
            : const Icon(Icons.image),
      ),
      title: Text(item['title']?.toString() ?? 'No Title'),
      subtitle: Text('Qty: ${item['quantity'] ?? 0}'),
      trailing: Text('Rs. ${price.toStringAsFixed(0)}'),
    );
  }
}
