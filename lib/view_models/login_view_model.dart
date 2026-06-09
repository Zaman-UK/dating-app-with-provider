import 'package:flutter/material.dart';
import 'auth_view_model.dart';

class LoginViewModel extends ChangeNotifier {
  AuthViewModel authVM;

  LoginViewModel(this.authVM);

  void updateAuthVM(AuthViewModel authVM) {
    this.authVM = authVM;
    notifyListeners();
  }

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isLoading = false;
  String? error;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }


  Future<bool> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) return false;

    isLoading = true;
    notifyListeners();

    try {
      await authVM.login(email, password);
      if (authVM.currentUser == null) {
        error = "Invalid credentials";
        return false;
      }
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> forgotPassword() async {
    final email = emailController.text.trim();
    if (email.isEmpty) return false;

    isLoading = true;
    notifyListeners();

    try {
      await authVM.resetPassword(email);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
