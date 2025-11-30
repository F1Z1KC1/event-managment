import 'package:hive/hive.dart';
import '../models/user.dart';
import '../utils/app_constants.dart';
import 'hive_service.dart';

class AuthService {
  final Box<User> _usersBox = HiveService.getUsersBox();
  final Box _settingsBox = HiveService.getSettingsBox();

  static const String _currentUserKey = HiveKeys.currentUserId;

  Future<User?> login(String email, String password) async {
    final users = _usersBox.values.where(
      (user) => user.email == email && user.password == password,
    );

    if (users.isNotEmpty) {
      final user = users.first;
      await _settingsBox.put(_currentUserKey, user.id);
      return user;
    }

    return null;
  }

  Future<User?> register(String email, String password, String name) async {
    final existingUsers = _usersBox.values.where(
      (user) => user.email == email,
    );

    if (existingUsers.isNotEmpty) {
      return null;
    }

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      password: password,
      name: name,
      createdAt: DateTime.now(),
    );

    await _usersBox.add(user);
    await _settingsBox.put(_currentUserKey, user.id);

    return user;
  }

  Future<void> logout() async {
    await _settingsBox.delete(_currentUserKey);
  }

  User? getCurrentUser() {
    final userId = _settingsBox.get(_currentUserKey);
    if (userId == null) return null;

    final users = _usersBox.values.where((user) => user.id == userId);
    return users.isNotEmpty ? users.first : null;
  }

  bool isLoggedIn() {
    return getCurrentUser() != null;
  }
}
