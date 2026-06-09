import 'package:dating_app/core/theme/app_colors.dart';
import 'package:dating_app/view_models/auth_view_model.dart';
import 'package:dating_app/view_models/singup_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/utils/error_handler.dart';
import '../widgets/text_field_widget.dart';
import '../widgets/elevated_button_widget.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    final signupVM = Provider.of<SignupViewModel>(context);
    final authVM = Provider.of<AuthViewModel>(context);

    // Form key for validation
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Sign Up',
          style: TextStyle(fontWeight: FontWeight.w500, color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ===== Email =====
                TextFieldWidget(
                  controller: signupVM.email,
                  labelText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: AppColors.darkBlue,
                    size: 20,
                  ),
                  validate: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email required';
                    }
                    // Simple email regex
                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );
                    if (!emailRegex.hasMatch(value)) {
                      return 'Invalid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ===== Password =====
                TextFieldWidget(
                  controller: signupVM.password,
                  labelText: 'Password',
                  obscureText: !signupVM.isPasswordVisible,
                  prefixIcon: const Icon(
                    Icons.lock,
                    color: AppColors.darkBlue,
                    size: 20,
                  ),
                  suffixIcon: InkWell(
                    onTap: signupVM.togglePasswordVisibility,
                    child: Icon(
                      signupVM.isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: AppColors.darkBlue,
                    ),
                  ),
                  validate: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password required';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // ===== Sign Up Button =====
                SizedBox(
                  width: double.infinity,
                  child: signupVM.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ElevatedButtonWidget(
                          text: 'Sign Up',
                          onPressed: () async {
                            // ✅ Validate the form first
                            if (!formKey.currentState!.validate()) {
                              return;
                            }

                            final success = await signupVM.signup();
                            if (!success) {
                              ErrorHandler.showError(
                                context,
                               'Signup failed',
                              );
                              return;
                            }

                            final route = await authVM.resolveInitialRoute();
                            if (!context.mounted) return;
                            Navigator.pushReplacementNamed(context, route);
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
