import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ListProgressWidget extends StatelessWidget {
  final int totalItems;
  final double itemDone;

  const ListProgressWidget({super.key, required this.totalItems, required this.itemDone});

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
              style: TextStyle(
                fontSize: 14,
                color: Colors.black.withValues(alpha: 0.8),
              ),
            ),
            Text(
              '${itemDone.toInt()}/$totalItems items',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
        Gap(12),
        LinearProgressIndicator(
          borderRadius: BorderRadius.circular(10),
          value: itemDone/100,
          minHeight: 10,
          backgroundColor: Colors.grey.withValues(alpha: 0.3),
          color: Color(0xff4F46E5),
        ),
      ],
    );
  }
}
