import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../presentation/splash/splash_page.dart'; // ← import splash, bukan login
import 'theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController(), permanent: true);

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AcademiX',
      theme: AppTheme.lightTheme, // ← light
      darkTheme: AppTheme.darkTheme, // ← dark
      themeMode: ThemeMode.system, // ← ikut sistem HP
      home: const SplashPage(),
    );
  }
}
