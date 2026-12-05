import 'package:flutter/material.dart';

/// Image.asset بس لو الصورة مش موجودة بيعرض fallback بدل ما يعمل Crash
class SafeAsset extends StatelessWidget {
  final String path;
  final Widget fallback;
  final double? width;
  final double? height;
  final BoxFit fit;

  const SafeAsset({
    super.key,
    required this.path,
    required this.fallback,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}