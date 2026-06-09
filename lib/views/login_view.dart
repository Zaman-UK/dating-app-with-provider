import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/error_handler.dart';
import '../view_models/auth_view_model.dart';
import '../view_models/login_view_model.dart';
import '../widgets/text_field_widget.dart';
import '../widgets/elevated_button_widget.dart';
import '../app/routes.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context, listen: false);

    return ChangeNotifierProvider(
      create: (_) => LoginViewModel(authVM),
      child: Consumer<LoginViewModel>(
        builder: (context, loginVM, _) {
          return Scaffold(
            backgroundColor: AppColors.white,
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
              backgroundColor: AppColors.darkBlue,
              iconTheme: const IconThemeData(color: Colors.white),
              centerTitle: true,
              title: const Text(
                'Login',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                ),
              ),
            ),
            body: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      Image.asset('assets/images/new2.png', scale: 3),
                      // SizedBox(height: 10,),
                      TextFieldWidget(
                        labelText: 'Email',
                        controller: loginVM.emailController,
                        keyboardType: TextInputType.emailAddress,
                        autofocus: true,
                        obscureText: false,

                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: AppColors.darkBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // ===== Password =====
                      TextFieldWidget(
                        prefixIcon: Icon(
                          Icons.lock,
                          color: AppColors.darkBlue,
                          size: 20,
                        ),
                        labelText: 'Password',
                        controller: loginVM.passwordController,
                        obscureText: !loginVM.isPasswordVisible,

                        suffixIcon: InkWell(
                          onTap: loginVM.togglePasswordVisibility,
                          child: Icon(
                            loginVM.isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: AppColors.darkBlue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // ===== Login Button =====
                      loginVM.isLoading
                          ? const CircularProgressIndicator(
                              color: AppColors.darkBlue,
                            )
                          : Row(
                              children: [
                                Expanded(
                                  child: ElevatedButtonWidget(
                                    text: 'Login',
                                    onPressed: () async {
                                      final success = await loginVM.login();

                                      if (!success) {
                                        ErrorHandler.showError(
                                          context,
                                          'Login failed',
                                        );
                                        return;
                                      }

                                      // Check if user has profile
                                      final hasProfile = await authVM
                                          .hasProfile();

                                      if (!context.mounted) return;

                                      if (hasProfile) {
                                        Navigator.pushReplacementNamed(
                                          context,
                                          AppRoutes.home,
                                        );
                                      } else {
                                        Navigator.pushReplacementNamed(
                                          context,
                                          AppRoutes.profileRegisterView,
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButtonWidget(
                              text: 'Sign Up?',
                              onPressed: () {
                                Navigator.pushNamed(context, AppRoutes.signup);
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButtonWidget(
                              text: 'Password Reset?',
                              onPressed: () async {
                                final email = loginVM.emailController.text
                                    .trim();
                                if (email.isEmpty) {
                                  ErrorHandler.showError(
                                    context,
                                    'Please enter your email first',
                                  );
                                  return;
                                }

                                final success = await loginVM.forgotPassword();
                                if (success) {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: const Text('Password Reset'),
                                      content: Text(
                                        'A password reset link has been sent to $email. '
                                        'Please check your email to reset your password.',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.of(ctx).pop(),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  ErrorHandler.showError(
                                    context,
                                    'Failed to send reset email. Please check the email address.',
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
