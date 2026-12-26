import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/customer_app/features/home/models/health_concern_model.dart';

void main() {
  test('every homepage concern has an image and a category destination', () {
    expect(HealthConcernModel.list, isNotEmpty);
    for (final concern in HealthConcernModel.list) {
      expect(concern.image, isNotEmpty, reason: concern.name);
      expect(concern.categoryName.trim(), isNotEmpty, reason: concern.name);
    }
  });

  test('excludes piles, psoriasis, and sciatica pain concerns', () {
    final concernNames = HealthConcernModel.list
        .map((concern) => concern.name)
        .toSet();

    expect(concernNames, isNot(contains('Piles')));
    expect(concernNames, isNot(contains('Psoriasis')));
    expect(concernNames, isNot(contains('Sciatica Pain')));
  });
}
