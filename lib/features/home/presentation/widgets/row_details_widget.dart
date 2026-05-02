import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class RowDetailsWidget extends StatelessWidget {
  final IconData? icon;
  final String title;
  const RowDetailsWidget({super.key, this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.black.withValues(alpha: 0.5), size: 20),
        Gap(8),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: Colors.black.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }
}
