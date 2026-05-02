import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class ClaimButtonWidget extends StatelessWidget {
  final bool isClaimed;
  final VoidCallback? onTap;

  const ClaimButtonWidget({super.key, required this.isClaimed, this.onTap});

  @override
  Widget build(BuildContext context) {
    if (isClaimed) {
      return Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xffDCFCE7),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.success),
        ),
        child: Row(
          children: [
            Icon(Icons.group_outlined, color: AppColors.success),
            Gap(10),
            Text(
              'You claimed this list',
              style: TextStyle(
                color: Color.fromARGB(255, 16, 70, 36),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.sw,
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.group_outlined, color: AppColors.surface),
            Gap(10),
            Text(
              'Claim This List',
              style: TextStyle(
                color: AppColors.surface,
                fontSize: 16,
                fontWeight: .w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
