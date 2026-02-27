import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  static const String _userKey = 'user_data';
  final _authStateController = StreamController<bool>.broadcast();

  AuthRepositoryImpl() {
    _checkInitialState();
  }

  Future<void> _checkInitialState() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.containsKey(_userKey);
    _authStateController.add(isLoggedIn);
  }

  @override
  Stream<bool> get authStateChanges => _authStateController.stream;

  @override
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Mock network delay
    // Mock login logic
    if (email.isNotEmpty && password.length >= 6) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userKey, '{"name": "MindCast User", "email": "$email"}');
      _authStateController.add(true);
      return true;
    }
    return false;
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    _authStateController.add(false);
  }

  @override
  Future<Map<String, String>?> getUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(_userKey);
    if (userData != null) {
      // Mock parsing JSON for simplicity in this example
      return {
        'name': 'MindCast User',
        'email': 'user@mindcast.com',
      };
    }
    return null;
  }
}
