import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const RouteApp());
}

class RouteApp extends StatelessWidget {
  const RouteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Route Contacts',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.navy,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.navy),
      ),
      home: const SplashScreen(),
    );
  }
}