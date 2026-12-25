import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../controller/analytics_controller.dart';
import '../../controller/manage_order_controller.dart';
import '../../controller/navigation_controller.dart';
import '../../screens/dashboard_home.dart';
import '../admin_auth_error.dart';
import '../admin_auth_repository.dart';
import '../admin_role.dart';
import '../admin_session_watcher.dart';
import '../screens/admin_login_screen.dart';

class AdminAuthController extends GetxController {
  AdminAuthController({AdminAuthRepository? repository})
    : _repo = repository ?? AdminAuthRepository();

  static AdminAuthController get instance => Get.find();

  static const _noAccess = 'This account does not have admin access.';

  final AdminAuthRepository _repo;
  final _watcher = AdminSessionWatcher();

  final isLoading = false.obs;
  final errorMessage = RxnString();
  final infoMessage = RxnString();
  final restoreFailed = false.obs;
  final Rxn<User> adminUser = Rxn<User>();
  final role = AdminRole.none.obs;
  final adminName = ''.obs;

  bool get isLoggedIn => adminUser.value != null;

  bool can(Permission p) => roleCan(role.value, p);

  @override
  void onReady() {
    super.onReady();
    restoreSession();
  }

  @override
  void onClose() {
    _watcher.stop();
    super.onClose();
  }

  Future<void> restoreSession() async {
    restoreFailed.value = false;
    errorMessage.value = null;
    try {
      final user = await _repo.restoreSession();
      if (user == null) {
        _showLogin();
        return;
      }
      final info = await _repo.fetchAdminInfo(user.uid);
      if (info.role == AdminRole.none) {
        await _endSession(_noAccess);
        return;
      }
      _startSession(user, info.role, info.name);
    } catch (error) {
      errorMessage.value = adminAuthErrorMessage(error);
      restoreFailed.value = true;
    }
  }

  Future<void> login(String email, String password) async {
    if (isLoading.value) return;
    _clearMessages();

    if (email.trim().isEmpty || password.isEmpty) {
      errorMessage.value = 'Please fill in all fields.';
      return;
    }
    try {
      isLoading.value = true;
      final res = await _repo.signIn(email, password);
      _startSession(res.user, res.role, res.name);
    } catch (e) {
      errorMessage.value = adminAuthErrorMessage(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendPasswordReset(String email) async {
    if (isLoading.value) return;
    _clearMessages();

    if (!GetUtils.isEmail(email.trim())) {
      errorMessage.value = 'Enter your email above, then tap Forgot password.';
      return;
    }
    const sent = 'If an account exists for this email, a reset link was sent.';
    try {
      isLoading.value = true;
      await _repo.sendPasswordReset(email);
      infoMessage.value = sent;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        infoMessage.value = sent;
      } else {
        errorMessage.value = adminAuthErrorMessage(e);
      }
    } catch (e) {
      errorMessage.value = adminAuthErrorMessage(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    if (isLoading.value) return;
    _clearMessages();
    isLoading.value = true;
    _watcher.stop();
    try {
      await _repo.signOut();
      _clearAdmin();
      _showLogin();
    } catch (error) {
      final uid = adminUser.value?.uid;
      if (uid != null) _watch(uid);
      errorMessage.value = adminAuthErrorMessage(error);
      Get.snackbar('Logout failed', errorMessage.value!);
    } finally {
      isLoading.value = false;
    }
  }

  void _startSession(User user, AdminRole adminRole, String name) {
    adminUser.value = user;
    role.value = adminRole;
    adminName.value = name;
    _watch(user.uid);
    _showDashboard();
  }

  void _watch(String uid) {
    _watcher.start(
      _repo,
      uid,
      onSessionLost: () =>
          _endSession('Your session ended. Please sign in again.'),
      onInfo: (info) {
        if (info.role == AdminRole.none) {
          _endSession(_noAccess);
          return;
        }
        adminName.value = info.name;
        if (info.role != role.value) {
          role.value = info.role;
          _showDashboard();
        }
      },
    );
  }

  Future<void> _endSession(String message) async {
    _watcher.stop();
    try {
      await _repo.signOut();
    } catch (_) {}
    _clearAdmin();
    errorMessage.value = message;
    _showLogin();
  }

  void _clearMessages() {
    errorMessage.value = null;
    infoMessage.value = null;
  }

  void _clearAdmin() {
    if (Get.isRegistered<AnalyticsController>()) {
      Get.delete<AnalyticsController>(force: true);
    }
    adminUser.value = null;
    role.value = AdminRole.none;
    adminName.value = '';
  }

  void _showDashboard() {
    Get.find<NavigationController>().updateIndex(AdminSection.dashboard.index);
    Get.delete<AdminOrderController>();
    if (!Get.isRegistered<AnalyticsController>()) {
      Get.put(AnalyticsController(), permanent: true);
    }
    Get.offAll(() => const DashboardHome());
  }

  void _showLogin() => Get.offAll(() => const AdminLoginScreen());
}
