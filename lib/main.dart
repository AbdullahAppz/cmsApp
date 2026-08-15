import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'core/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UniversityCMSApp());
}

class UniversityCMSApp extends StatelessWidget {
  const UniversityCMSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'University Complaint Management System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
        ),
      ),
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}