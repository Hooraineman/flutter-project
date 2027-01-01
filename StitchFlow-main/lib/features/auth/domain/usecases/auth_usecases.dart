import 'package:stitchflow/core/error/failure.dart';
import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/auth/domain/entities/sign_up_data.dart';
import 'package:stitchflow/features/auth/domain/repositories/auth_repository.dart';

void _checkPassword(String p, String confirm) {
  if (p.length < 8) throw const Failure('Password must be at least 8 characters');
  if (p != confirm) throw const Failure('Passwords do not match');
}

class SignIn implements UseCase<void, ({String email, String password})> {
  final AuthRepository _repo;
  SignIn(this._repo);
  @override
  Future<void> call(({String email, String password}) p) {
    if (p.email.isEmpty || p.password.isEmpty) throw const Failure('Enter your email and password');
    return _repo.signIn(p.email, p.password);
  }
}

class SignUp implements UseCase<void, ({String name, String shop, String phone, String email, String password, String confirm})> {
  final AuthRepository _repo;
  SignUp(this._repo);
  @override
  Future<void> call(({String name, String shop, String phone, String email, String password, String confirm}) p) {
    if ([p.name, p.shop, p.phone, p.email].any((e) => e.isEmpty)) throw const Failure('Please fill in all fields');
    _checkPassword(p.password, p.confirm);
    return _repo.signUp(SignUpData(name: p.name, shop: p.shop, phone: p.phone, email: p.email, password: p.password));
  }
}

class SendResetLink implements UseCase<void, String> {
  final AuthRepository _repo;
  SendResetLink(this._repo);
  @override
  Future<void> call(String email) {
    if (!email.contains('@')) throw const Failure('Enter a valid email address');
    return _repo.sendResetLink(email);
  }
}

class ResetPassword implements UseCase<void, ({String password, String confirm})> {
  final AuthRepository _repo;
  ResetPassword(this._repo);
  @override
  Future<void> call(({String password, String confirm}) p) {
    _checkPassword(p.password, p.confirm);
    return _repo.resetPassword(p.password);
  }
}
