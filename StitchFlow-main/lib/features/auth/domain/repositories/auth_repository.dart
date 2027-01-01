import 'package:stitchflow/features/auth/domain/entities/sign_up_data.dart';

abstract class AuthRepository {
  Future<void> signIn(String email, String password);
  Future<void> signUp(SignUpData data);
  Future<void> sendResetLink(String email);
  Future<void> resetPassword(String newPassword);
}
