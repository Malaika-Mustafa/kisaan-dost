import 'package:flutter/material.dart';
import 'package:kisaan_dost/src/core/services/routing_service/app_routes.dart';
import 'package:kisaan_dost/src/core/services/routing_service/named_routes.dart';
import 'dart:async';

import '../../../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      AppRouterGo.pushReplacement(languageSelectionScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/app-logo.jpeg', width: 120, height: 120),
            const SizedBox(height: 20),

            const Text(
              'کسان دوست',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.secondaryGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
