import 'package:any_image_view/any_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class ItemCardWidget extends StatelessWidget {
  final String itemName;
  final String itemDescription;
  final String imagePath;
  const ItemCardWidget({
    super.key,
    required this.itemName,
    required this.itemDescription,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: kElevationToShadow[2],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              AnyImageView(
                borderRadius: BorderRadius.circular(10),
                imagePath: imagePath,
                height: 70,
                width: 70,
              ),
              Gap(15),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      itemName,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Gap(6),
                    Text(
                      itemDescription,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xffF1F5F9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Pending',
                  style: TextStyle(color: AppColors.textHint),
                ),
              ),
            ],
          ),

          Gap(20),

          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Expanded(
                child: _ActionChip(
                  title: 'Mark Done',
                  color: AppColors.success.withValues(alpha: 0.2),
                  textColor: AppColors.successText,
                ),
              ),
              Gap(5),
              Expanded(
                child: _ActionChip(
                  title: 'Not Available',
                  color: AppColors.error.withValues(alpha: 0.2),
                  textColor: AppColors.errorText,
                ),
              ),
              
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final String title;
  final Color color;
  final Color textColor;

  const _ActionChip({
    required this.title,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      alignment: .center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
      ),
    );
  }
}
