import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  AuthProvider() {
    _currentUser = _authService.getCurrentUser();
  }

  Future<bool> login(String email, String password) async {
    final user = await _authService.login(email, password);

    if (user != null) {
      _currentUser = user;
      notifyListeners();
      return true;
    }

    return false;
  }

  Future<bool> register(String email, String password, String name) async {
    final user = await _authService.register(email, password, name);

    if (user != null) {
      _currentUser = user;
      notifyListeners();
      return true;
    }

    return false;
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    notifyListeners();
  }
}
