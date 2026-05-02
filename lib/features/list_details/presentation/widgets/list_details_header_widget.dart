import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_progress_widget.dart';

class ListDetailsHeaderWidget extends StatelessWidget {
  final String listTitle;
  final String listSubTitle;
  final int totalItems;
  final int itemDone;
  const ListDetailsHeaderWidget({
    super.key,
    required this.listTitle,
    required this.listSubTitle,
    required this.totalItems,
    required this.itemDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        boxShadow: kElevationToShadow[2],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            listTitle,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          Gap(8),
          Text(
            listSubTitle,
            style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
          ),
          Gap(30),
          ListProgressWidget(totalItems: totalItems, itemDone: itemDone),
        ],
      ),
    );
  }
}
