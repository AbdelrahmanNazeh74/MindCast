import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/auth_repository_impl.dart';

abstract class AuthRepository {
  Future<bool> login(String email, String password);
  Future<void> logout();
  Future<Map<String, String>?> getUserProfile();
  Stream<bool> get authStateChanges;
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});
