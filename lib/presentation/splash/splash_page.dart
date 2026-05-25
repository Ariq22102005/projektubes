import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../main_wrapper/main_wrapper_page.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../auth/login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      final authController = Get.find<AuthController>();

      final user = authController.firebaseUser.value;

      if (user != null) {
        Get.offAll(() => const MainWrapperPage());
      } else {
        Get.offAll(() => LoginPage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              width: 140,
              height: 140,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                gradient: const LinearGradient(
                  colors: [AppColors.primary, Colors.blue],
                ),

                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.7),

                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),

              child: const Icon(Icons.school, size: 70, color: Colors.white),
            ),

            const SizedBox(height: 40),

            const Text(
              "AcademiX",
              style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 14),

            const Text(
              "Smart Academic Assistant",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 50),

            const CircularProgressIndicator(color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
