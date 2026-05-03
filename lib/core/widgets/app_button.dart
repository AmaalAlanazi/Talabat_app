import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/core/widgets/loading_widget.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.title,
    required this.onTap,
    this.isLoading = false,
  });

  final String title;
  final void Function()? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: 55,
        width: 100.sw,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.primary.withAlpha(144),
          border: Border.all(color:AppColors.primary.withAlpha(24),),
        ),
        child: Center(
          child: isLoading
              ? const LoadingWidget()
              : Text(
                  title,
                  style: const TextStyle(
                    color:AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
        ),
      ),
    );
  }
}