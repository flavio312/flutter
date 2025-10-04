import 'package:flutter/material.dart';
import 'package:clases/features/authentication/domain/usecases/login_user.dart';
import 'package:clases/features/authentication/domain/usecases/register_user.dart';
import 'package:clases/features/authentication/domain/entities/user.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUser loginUser;
  final RegisterUser registerUser;

  AuthProvider({
    required this.loginUser,
    required this.registerUser,
  });

  bool isLoading = false;
  String? userToken;
  Auth? currentUser;
  String? message;

  Future<void> login(String email, String password) async {
    isLoading = true;
    message = null;
    notifyListeners();

    final result = await loginUser(email, password);

    result.fold(
          (failure) {
        message = "Error: ${failure.message}";
        userToken = null;
      },
          (token) {
        userToken = token;
        message = "Login exitoso ✅";
      },
    );

    isLoading = false;
    notifyListeners();
  }

  Future<void> register(String name, String email, String password) async {
    isLoading = true;
    message = null;
    notifyListeners();

    final result = await registerUser(name, email, password);

    result.fold(
          (failure) {
        message = "Error: ${failure.message}";
        currentUser = null;
      },
          (auth) {
        currentUser = auth;
        message = "Registro exitoso de ${auth.name} ✅";
      },
    );

    isLoading = false;
    notifyListeners();
  }

  void logout() {
    userToken = null;
    currentUser = null;
    message = null;
    notifyListeners();
  }

  bool get isAuthenticated => userToken != null;
}