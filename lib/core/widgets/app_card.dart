import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
  });

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.sw,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: const Color.fromARGB(255, 55, 56, 60).withAlpha(24),
          border: Border.all(color: const Color.fromARGB(255, 43, 45, 48).withAlpha(24),),
        ),
        child: child,
      ),
    );
  }
}