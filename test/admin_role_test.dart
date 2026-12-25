import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:new_ecommerce_app/admin_panel/auth/admin_auth_error.dart';
import 'package:new_ecommerce_app/admin_panel/auth/admin_role.dart';

void main() {
  group('roleFromString', () {
    test('normalizes case and surrounding whitespace', () {
      expect(roleFromString('  MANAGER '), AdminRole.manager);
    });

    test('denies access for missing or unknown roles', () {
      expect(roleFromString(null), AdminRole.none);
      expect(roleFromString('owner'), AdminRole.none);
    });
  });

  group('roleCan', () {
    test('grants only permissions assigned to the role', () {
      expect(roleCan(AdminRole.agent, Permission.updateOrders), isTrue);
      expect(roleCan(AdminRole.agent, Permission.deleteOrders), isFalse);
      expect(roleCan(AdminRole.none, Permission.viewDashboard), isFalse);
    });
  });

  group('adminAuthErrorMessage', () {
    test(
      'provides specific messages for sign-in and profile lookup errors',
      () {
        expect(
          adminAuthErrorMessage(FirebaseAuthException(code: 'invalid-email')),
          'Please enter a valid email.',
        );
        expect(
          adminAuthErrorMessage(
            FirebaseException(plugin: 'cloud_firestore', code: 'unavailable'),
          ),
          'Unable to verify admin access. Check your connection and try again.',
        );
      },
    );

    test('preserves expected admin-auth errors', () {
      expect(
        adminAuthErrorMessage(
          const AdminAuthException('This account does not have admin access.'),
        ),
        'This account does not have admin access.',
      );
    });
  });
}
