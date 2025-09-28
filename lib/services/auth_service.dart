import '../models/user_model.dart';

class AuthService {
  final List<User> _users = [
    User(username: 'admin', password: '123456', fullName: 'Administrador'),
    User(username: 'user1', password: 'password', fullName: 'Usuario Uno'),
    User(username: 'demo', password: 'demo', fullName: 'Usuario Demo'),
  ];

  Future<User?> login(String username, String password) async {
    await Future.delayed(Duration(seconds: 1));

    try {
      final user = _users.firstWhere(
            (user) => user.username == username && user.password == password,
      );
      return user;
    } catch (e) {
      return null;
    }
  }

  Future<void> logout() async {
    await Future.delayed(Duration(milliseconds: 500));
  }
}