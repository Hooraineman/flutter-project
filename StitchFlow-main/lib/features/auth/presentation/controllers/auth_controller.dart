import 'package:flutter/foundation.dart';
import 'package:stitchflow/core/error/failure.dart';
import 'package:stitchflow/features/auth/domain/usecases/auth_usecases.dart';

/// Every method returns an error message, or null on success.
class AuthController extends ChangeNotifier {
  final SignIn _signIn;
  final SignUp _signUp;
  final SendResetLink _sendResetLink;
  final ResetPassword _resetPassword;
  AuthController(this._signIn, this._signUp, this._sendResetLink, this._resetPassword);

  bool loading = false;

  Future<String?> _run(Future<void> Function() action) async {
    loading = true;
    notifyListeners();
    try {
      await action();
      return null;
    } on Failure catch (e) {
      return e.message;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<String?> signIn(String email, String password) => _run(() => _signIn((email: email, password: password)));
  Future<String?> signUp(({String name, String shop, String phone, String email, String password, String confirm}) p) =>
      _run(() => _signUp(p));
  Future<String?> sendResetLink(String email) => _run(() => _sendResetLink(email));
  Future<String?> resetPassword(String password, String confirm) =>
      _run(() => _resetPassword((password: password, confirm: confirm)));
}
