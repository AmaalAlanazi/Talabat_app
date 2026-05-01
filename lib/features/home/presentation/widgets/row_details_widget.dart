import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class RowDetailsWidget extends StatelessWidget {
  final IconData? icon;
  final String title;
  const RowDetailsWidget({super.key, this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textHint, size: 20),
        Gap(8),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textHint
          ),
        ),
      ],
    );
  }
}
