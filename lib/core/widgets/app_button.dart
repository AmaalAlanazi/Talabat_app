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
    return ElevatedButton(
      onPressed: isLoading ? null : onTap,
      style: ElevatedButton.styleFrom(fixedSize: Size(100.sw, 45)),
      child: isLoading
          ? LoadingWidget()
          : Text(
              title,
              style: TextStyle(
                color: AppColors.background,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
    );
  }
}
