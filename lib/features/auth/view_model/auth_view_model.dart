import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../service/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authViewModelProvider =
    StateNotifierProvider<AuthViewModel, AsyncValue<User?>>(
  (ref) => AuthViewModel(ref.read(authServiceProvider)),
);

class AuthViewModel extends StateNotifier<AsyncValue<User?>> {
  final AuthService _authService;

  AuthViewModel(this._authService)
      : super(const AsyncValue.data(null)) {
    _authService.authStateChanges.listen(
      (user) => state = AsyncValue.data(user),
    );
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    try {
      await _authService.signIn(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      state = AsyncValue.error(
        _mapFirebaseError(e),
        StackTrace.current,
      );
    } catch (_) {
      state = AsyncValue.error(
        'Something went wrong. Please try again.',
        StackTrace.current,
      );
    }
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'network-request-failed':
        return 'Check your internet connection.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
  }
}
