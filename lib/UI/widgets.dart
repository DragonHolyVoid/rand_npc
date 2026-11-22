import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/Mountainous_background.webp',
            fit: BoxFit.cover
          ),
        ),

        Positioned.fill(
          child: Container(
            color: Colors.white.withValues(alpha: 0.30),
          ),
        ),

        child,
      ],
    );
  }
}

class AppColors {
  static const headerRed = Color(0xFF920000);
  static const parchment = Color(0xFFE3C9AA);
  static const parchmentDark = Color(0xFFC9AE8C);
  static const accentGold = Color(0xFFFFC94D);
  static const shadowBlack = Color(0xFF111111);
}