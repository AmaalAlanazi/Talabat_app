import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class BgContainer extends StatelessWidget {
  final Widget? child;
  const BgContainer({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      width: 100.w,
      decoration: BoxDecoration(
        color: AppColors.background
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.bottomLeft,
            radius: 2,
            colors: [
              Color.fromARGB(255, 252, 255, 61).withValues(alpha: 0.15),
              Colors.transparent,
            ],
          ),
        ),
        child: child,
      ),
    );
  }
}
