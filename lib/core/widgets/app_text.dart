import 'package:flutter/material.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;

  const AppText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary.withAlpha(8),
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }
}