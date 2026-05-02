import 'package:flutter/material.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class BgContainer extends StatelessWidget {
  final Widget child;

  const BgContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color:AppColors.background,
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}