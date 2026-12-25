import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/customer_app/features/product/models/product_model.dart';

void main() {
  test(
    'product model preserves draft status and defaults old products to live',
    () {
      final draft = ProductModel.fromSnapshot({
        'isDraft': true,
        'title': 'Unpublished product',
        'images': [],
        'price': [],
        'qty': [],
        'size': [],
        'availability': 'In Stock',
      }, 'draft-id');
      final published = ProductModel.fromSnapshot({
        'title': 'Published product',
        'images': [],
        'price': [],
        'qty': [],
        'size': [],
        'availability': 'In Stock',
      }, 'published-id');

      expect(draft.isDraft, isTrue);
      expect(draft.toJson()['isDraft'], isTrue);
      expect(published.isDraft, isFalse);
    },
  );
}
