import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/customer_app/core/utils/validators.dart';

void main() {
  group('password validators', () {
    test('login accepts a non-empty password shorter than six characters', () {
      expect(AppValidators.loginPassword('abc'), isNull);
    });

    test('login still requires a password', () {
      expect(AppValidators.loginPassword(''), isNotNull);
    });

    test('new password still requires at least six characters', () {
      expect(AppValidators.password('abc'), isNotNull);
      expect(AppValidators.password('abcdef'), isNull);
    });
  });
}
