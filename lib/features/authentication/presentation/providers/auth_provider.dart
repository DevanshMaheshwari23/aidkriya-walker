import 'package:flutter/material.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import '../../domain/entities/user_entity.dart';
class AuthProvider with ChangeNotifier {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  UserEntity? user;
  bool isLoading = false;
  String? error;
  AuthProvider({required this.loginUseCase, required this.signupUseCase});
  Future<void> login(String email, String password) async {
    isLoading = true; error = null;
    notifyListeners();
    try {
      user = await loginUseCase.call(email, password);
    } catch (e) {
      error = 'Login failed: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<void> signup(Map<String, dynamic> userData) async {
    isLoading = true; error = null;
    notifyListeners();
    try {
      user = await signupUseCase.call(userData);
    } catch (e) {
      error = 'Signup failed: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
