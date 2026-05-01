import 'package:any_image_view/any_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ItemCardWidget extends StatelessWidget {
  final String itemName;
  final String itemDescription;
  final String imagePath;
  const ItemCardWidget({
    super.key,
    required this.itemName,
    required this.itemDescription, required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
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
                        color: Colors.black,
                      ),
                    ),
                    Gap(6),
                    Text(
                      itemDescription,
                      style: TextStyle(color: Color(0xff64748B)),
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
                child: Text('Pending'),
              ),
            ],
          ),

          Gap(20),

          Row(
            mainAxisAlignment: .spaceBetween,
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
        style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
      ),
    );
  }
}
