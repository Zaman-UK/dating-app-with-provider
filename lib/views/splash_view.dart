import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:dating_app/widgets/app_loader_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../view_models/auth_view_model.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigate();
    });
  }

  Future<void> _navigate() async {
    // Wait 3 seconds for splash animation
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final authVM = context.read<AuthViewModel>();

    // Get initial route dynamically
    final route = await authVM.resolveInitialRoute();

    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Image.asset('assets/images/new1.png',scale: 2.5,),
              const SizedBox(height: 20),

              // Animated subtitle
              DefaultTextStyle(
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                child: AnimatedTextKit(
                  repeatForever: true,
                  pause: const Duration(milliseconds: 1000),
                  animatedTexts: [
                    TyperAnimatedText(
                      'Find your soulmate or your best match',
                      textStyle: const TextStyle(color: AppColors.darkBlue),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Loading indicator
              const AppSpinKitLoader(type: AppLoaderType.fadingCircle,color: Colors.blue,),
            ],
          ),
        ),
      ),
    );
  }
}
