import 'package:flutter/material.dart';
import 'auth_view_model.dart';

class SignupViewModel extends ChangeNotifier {
  final AuthViewModel authVM;

  SignupViewModel(this.authVM);

  // Controllers
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  bool isPasswordVisible = false;
  bool get isLoading => authVM.isLoading;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  /// Signup function
  Future<bool> signup() async {
    final emailValue = email.text.trim();
    final passwordValue = password.text.trim();

    if (emailValue.isEmpty || passwordValue.isEmpty) return false;

    // ✅ Use AuthViewModel loading/error states
    authVM.setLoading(true);
    authVM.clearError();

    try {
      // ✅ Call AuthViewModel signup
      final success = await authVM.signup(emailValue, passwordValue);

      if (!success) {
        // Optional: read error from AuthViewModel
        final err = authVM.error;
        print("Signup failed: $err");
      }

      return success;
    } catch (e) {
      authVM.setError(e.toString());
      return false;
    } finally {
      authVM.setLoading(false);
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();

    super.dispose();
  }
}
