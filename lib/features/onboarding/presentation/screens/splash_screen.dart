import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/routes/app_routes.dart';
import 'package:nexora_smart_dashboard/core/constants/app_images.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: AppImage(
          assetPath: AppImages.appLogo,
          width: 230,
          height: 230,
          fit: BoxFit.contain,
          placeholderColor: Colors.transparent,
        ),
      ),
    );
  }
}
