import 'dart:async';

import 'package:flutter/material.dart';
import 'package:food_app/core/constants/app_assets.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/storage/shared_prefs_service.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart'; // Next Screen Import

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
    // 3 Seconds delay ke baad Next Screen par navigate karega
    _timer = Timer(const Duration(seconds: 3), () {
      // if (mounted) {
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      //   );
      // }
      context.go(RouterName.onboarding);
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Memory leak se bachne ke liye timer cancel
    super.dispose();
  }
  Future<void> checkInitialRoute(BuildContext context) async {
  bool isFirstTime = await SharedPrefService.isFirstTimeUser();

  if (context.mounted) {
    if (isFirstTime) {
      context.go(RouterName.onboarding);
    } else {
      context.go(RouterName.mainScreen);
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: , // Primary Yellow background
      backgroundColor: AppColors.yellowBase, // Primary Yellow background
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo Image
              Image.asset(
                AppAssets.logo,
                width: 180,
                height: 180,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.broken_image,
                    size: 80,
                    color: AppColors.lightBlack,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
