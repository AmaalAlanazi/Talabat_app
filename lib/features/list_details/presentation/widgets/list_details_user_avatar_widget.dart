import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class ListDetailsUserAvatarWidget extends StatelessWidget {
  final String userName;
  final VoidCallback? onTap;

  const ListDetailsUserAvatarWidget({
    super.key,
    required this.userName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Column(
        mainAxisSize: .min,
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.info.withValues(alpha: 0.2),
            ),
            child: Icon(Icons.person, color: AppColors.info),
          ),
          Gap(8),
          Text(
            userName,
            style: TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
