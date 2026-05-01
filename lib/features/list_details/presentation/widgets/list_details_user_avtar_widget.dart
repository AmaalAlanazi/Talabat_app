import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class ListDetailsUserAvatarWidget extends StatelessWidget {
  final String userName;
  const ListDetailsUserAvatarWidget({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                shape: .circle,
                color: AppColors.info,
              ),
              child: Icon(Icons.person, color: AppColors.surface),
            ),
            Gap(10),
            Text(userName),
          ],
        ),
      ],
    );
  }
}
