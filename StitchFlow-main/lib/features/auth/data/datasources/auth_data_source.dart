import 'package:firebase_auth/firebase_auth.dart';
import 'package:stitchflow/core/error/failure.dart';
import 'package:stitchflow/features/auth/domain/entities/sign_up_data.dart';

abstract class AuthDataSource {
  Future<void> signIn(String email, String password);
  Future<void> signUp(SignUpData data);
  Future<void> sendResetLink(String email);
  Future<void> resetPassword(String newPassword);
}

class FirebaseAuthDataSource implements AuthDataSource {
  final FirebaseAuth _auth;

  FirebaseAuthDataSource(this._auth);

  String _errorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-not-found':
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'weak-password':
        return 'Please choose a stronger password.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Failure(_errorMessage(e));
    }
  }

  @override
  Future<void> signUp(SignUpData data) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: data.email,
        password: data.password,
      );

      await credential.user?.updateDisplayName(data.name);
    } on FirebaseAuthException catch (e) {
      throw Failure(_errorMessage(e));
    }
  }

  @override
  Future<void> sendResetLink(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Failure(_errorMessage(e));
    }
  }

  @override
  Future<void> resetPassword(String newPassword) async {
    try {
      final user = _auth.currentUser;

      if (user == null) {
        throw const Failure(
          'Please sign in before updating your password.',
        );
      }

      await user.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      throw Failure(_errorMessage(e));
    }
  }
}