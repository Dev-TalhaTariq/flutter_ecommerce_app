import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/customer_app/features/cart/models/cart_item_model.dart';

void main() {
  group('CartItemModel', () {
    test('round-trips saved cart fields', () {
      final item = CartItemModel(
        productId: 'product-1',
        title: 'Herbal Oil',
        image: 'https://example.com/oil.png',
        size: '30 ml',
        price: 850,
        quantity: 2,
        isBundle: true,
        discount: '15%',
      );

      final restored = CartItemModel.fromJson(item.toJson());

      expect(restored.productId, item.productId);
      expect(restored.title, item.title);
      expect(restored.image, item.image);
      expect(restored.size, item.size);
      expect(restored.price, item.price);
      expect(restored.quantity, item.quantity);
      expect(restored.isBundle, item.isBundle);
      expect(restored.discount, item.discount);
    });

    test('uses safe defaults for missing saved fields', () {
      final item = CartItemModel.fromJson({'quantity': 0});

      expect(item.productId, isEmpty);
      expect(item.price, 0);
      expect(item.quantity, 1);
      expect(item.isBundle, isFalse);
    });
  });
}
