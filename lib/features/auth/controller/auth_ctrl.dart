import 'package:zeina_seller/main.export.dart';

import '../../settings/controller/auth_config_ctrl.dart';
import '../repository/auth_repo.dart';

final authCtrlProvider =
    NotifierProvider<AuthCtrlNotifier, bool>(AuthCtrlNotifier.new);

class AuthCtrlNotifier extends Notifier<bool> {
  final _repo = locate<AuthRepo>();

  Future<void> login(String name, String pass) async {
    final data = await _repo.loginUser(name, pass);
    await data.fold(
      (l) async => Toaster.showError(l),
      (r) async {
        await _repo.saveToken(r.data);
        _loadSellerData();
        Toaster.showSuccess(TR.current.login_success);
        // Only when it worked: this rebuilds the pages and would empty the form.
        ref.invalidateSelf();
      },
    );
  }

  Future<void> register(QMap formData) async {
    final data = await _repo.registerUser(formData);
    await data.fold(
      (l) async => Toaster.showError(l),
      (r) async {
        await _repo.saveToken(r.data);
        _loadSellerData();
        Toaster.showSuccess(TR.current.register_success);
        // Only when it worked: this rebuilds the pages and would empty the form.
        ref.invalidateSelf();
      },
    );
  }

  /// The plan, categories and shipping options of the seller who just signed
  /// in. Without this the app kept an empty plan until its next start and said
  /// there was no subscription.
  void _loadSellerData() {
    ref.invalidate(authConfigCtrlProvider);
    ref.read(authConfigCtrlProvider);
  }

  Future<void> updatePassword(QMap formData) async {
    final data = await _repo.updatePassword(formData);
    data.fold(
      (l) => Toaster.showError(l),
      (r) => Toaster.showSuccess(r.data),
    );
    ref.invalidateSelf();
  }

  Future<bool> emailVerify(String email) async {
    final data = await _repo.emailVerify(email);
    return data.fold(
      (l) {
        Toaster.showError(l);
        return false;
      },
      (r) {
        Toaster.showSuccess(r.data);
        return true;
      },
    );
  }

  Future<bool> verifyOTP(QMap formData) async {
    final data = await _repo.verifyOTP(formData);

    return data.fold(
      (l) {
        Toaster.showError(l);
        return false;
      },
      (r) {
        Toaster.showSuccess(r.data);
        return true;
      },
    );
  }

  Future<bool> resetPassword(QMap formData) async {
    final data = await _repo.resetPassword(formData);
    return data.fold(
      (l) {
        Toaster.showError(l);
        return false;
      },
      (r) {
        Toaster.showSuccess(r.data);
        return true;
      },
    );
  }

  Future<void> logout([bool callApi = true]) async {
    if (callApi) {
      final data = await _repo.logOut();
      data.fold(
        (l) => Toaster.showError(l),
        (r) => Toaster.showSuccess(r.data),
      );
    } else {
      await _repo.deleteToken();
    }
    ref.invalidate(localAuthConfigProvider);
    ref.invalidateSelf();
  }

  /// Deletes the account on the server, then signs out on this device.
  Future<bool> deleteAccount() async {
    final data = await _repo.deleteAccount();
    final ok = data.fold(
      (l) {
        Toaster.showError(l);
        return false;
      },
      (r) {
        Toaster.showSuccess(r.data);
        return true;
      },
    );
    if (ok) {
      await _repo.deleteToken();
      ref.invalidate(localAuthConfigProvider);
      ref.invalidateSelf();
    }
    return ok;
  }

  Future<void> _setupFireMsg(bool isLoggedIn) async {
    final fcm = FireMessage.instance;
    await fcm?.updateServerToken(isLoggedIn);
  }

  @override
  bool build() {
    Logger('auth init', 'AuthCtrl');
    final loggedIn = _repo.getToken();
    final isLoggedIn = loggedIn != null;
    _setupFireMsg(isLoggedIn);
    return isLoggedIn;
  }
}
