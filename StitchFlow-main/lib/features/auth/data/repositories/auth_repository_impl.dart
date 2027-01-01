import 'package:stitchflow/features/auth/data/datasources/auth_data_source.dart';
import 'package:stitchflow/features/auth/domain/entities/sign_up_data.dart';
import 'package:stitchflow/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _ds;
  AuthRepositoryImpl(this._ds);
  @override
  Future<void> signIn(String email, String password) => _ds.signIn(email, password);
  @override
  Future<void> signUp(SignUpData data) => _ds.signUp(data);
  @override
  Future<void> sendResetLink(String email) => _ds.sendResetLink(email);
  @override
  Future<void> resetPassword(String newPassword) => _ds.resetPassword(newPassword);
}
