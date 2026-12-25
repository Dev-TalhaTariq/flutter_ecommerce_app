import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/shared/core/product_category.dart';

void main() {
  test('Featured is reserved and cannot be selected as a category', () {
    expect(ProductCategory.isSelectable('Featured'), isFalse);
    expect(ProductCategory.isSelectable(' featured '), isFalse);
    expect(ProductCategory.isSelectable('Joints & Muscles'), isTrue);
    expect(ProductCategory.isSelectable('  Hair Care  '), isTrue);
    expect(ProductCategory.isSelectable('  '), isFalse);
  });
}
