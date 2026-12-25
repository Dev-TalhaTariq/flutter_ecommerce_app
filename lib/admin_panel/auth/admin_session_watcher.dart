import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import './admin_auth_repository.dart';

class AdminSessionWatcher {
  StreamSubscription<User?>? _authSub;
  StreamSubscription<AdminInfo>? _infoSub;

  void start(
      AdminAuthRepository repo,
      String uid, {
        required void Function(AdminInfo info) onInfo,
        required void Function() onSessionLost,
      }) {
    stop();
    _authSub = repo.authChanges().listen((user) {
      if (user?.uid != uid) onSessionLost();
    });
    _infoSub = repo.watchAdminInfo(uid).listen(
      onInfo,
      onError: (Object error) {
        if (error is FirebaseException && error.code == 'permission-denied') {
          onSessionLost();
        }
      },
    );
  }

  void stop() {
    _authSub?.cancel();
    _infoSub?.cancel();
    _authSub = null;
    _infoSub = null;
  }
}