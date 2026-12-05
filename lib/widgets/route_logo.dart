import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'safe_asset.dart';

class RouteLogo extends StatelessWidget {
  final double height;

  const RouteLogo({super.key, this.height = 40});

  @override
  Widget build(BuildContext context) {
    return SafeAsset(
      path: 'assets/images/route_logo.png',
      height: height,
      fallback: Text(
        'Route',
        style: TextStyle(
          color: AppColors.cream,
          fontSize: height * 0.8,
          fontWeight: FontWeight.w300,
        ),
      ),
    );
  }
}