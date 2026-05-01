import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ItemCardWidget extends StatelessWidget {
  const ItemCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kElevationToShadow[2],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              Icon(Icons.circle_outlined, color: Color(0xffCBD5F5)),
              Gap(12),
              Expanded(
                child: Text(
                  'Milk',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Color(0xffF1F5F9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Pending'),
              ),
            ],
          ),

          Gap(6),

          Padding(
            padding: EdgeInsets.only(left: 32),
            child: Text(
              '2 liters',
              style: TextStyle(color: Color(0xff64748B)),
            ),
          ),

          Gap(10),

          Container(
            margin: EdgeInsets.only(left: 32),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(0xffF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Low-fat preferred',
              style: TextStyle(color: Color(0xff64748B)),
            ),
          ),

          Gap(14),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _ActionChip(
                title: 'Mark Done',
                color: Color(0xffDCFCE7),
                textColor: Color(0xff166534),
              ),
              _ActionChip(
                title: 'Not Available',
                color: Color(0xffFEE2E2),
                textColor: Color(0xff991B1B),
              ),
              _ActionChip(
                title: 'Replaced',
                color: Color(0xffFEF3C7),
                textColor: Color(0xff92400E),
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
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}