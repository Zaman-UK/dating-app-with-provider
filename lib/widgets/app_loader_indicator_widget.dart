import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

/// Spinner types you can choose
enum AppLoaderType { rotatingCircle, fadingCircle, squareCircle }

/// A reusable loader widget for Flutter apps
class AppSpinKitLoader extends StatelessWidget {
  final AppLoaderType type;
  final Color color;
  final double size;
  final AnimationController? controller;

  const AppSpinKitLoader({
    super.key,
    this.type = AppLoaderType.rotatingCircle,
    this.color = Colors.white,
    this.size = 50.0,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      /// 🔹 Rotating Circle
      case AppLoaderType.rotatingCircle:
        return SpinKitRotatingCircle(color: color, size: size);

      /// 🔹 Fading Circle (supports custom alpha per item)
      case AppLoaderType.fadingCircle:
        return SpinKitFadingCircle(
          size: size,
          itemBuilder: (context, index) {
            return DecoratedBox(
              decoration: BoxDecoration(
                color: index.isEven
                    ? color
                    : color.withValues(alpha: 0.5), // modern, no warning
              ),
            );
          },
        );

      /// 🔹 Square Circle (needs AnimationController if you want custom timing)
      case AppLoaderType.squareCircle:
        return SpinKitSquareCircle(
          color: color,
          size: size,
          controller: controller,
        );
    }
  }
}
