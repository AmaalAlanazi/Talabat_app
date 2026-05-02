import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class ListProgressWidget extends StatelessWidget {
  final int totalItems;
  final int itemDone;

  const ListProgressWidget({
    super.key,
    required this.totalItems,
    required this.itemDone,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              'Progress',
              style: TextStyle(fontSize: 14, color: AppColors.textHint),
            ),
            Text(
              '${itemDone.toInt()}/$totalItems items',
              style: TextStyle(fontSize: 14, color: AppColors.textHint),
            ),
          ],
        ),
        Gap(12),
        LinearProgressIndicator(
          borderRadius: BorderRadius.circular(10),
          value: totalItems == 0 ? 0 : itemDone / totalItems,
          minHeight: 10,
          backgroundColor: AppColors.divider,
          color: AppColors.primary,
        ),
      ],
    );
  }
}
