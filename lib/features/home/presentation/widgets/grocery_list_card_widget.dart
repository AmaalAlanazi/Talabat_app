import 'package:any_image_view/any_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/features/home/domain/entities/grocery_list_entity.dart';

class GroceryListCardWidget extends StatelessWidget {
  final GroceryListEntity groceryList;

  const GroceryListCardWidget({super.key, required this.groceryList});

  String get formattedDate {
    return '${groceryList.date.month}/${groceryList.date.day}/${groceryList.date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xffE2E8F0)),
        borderRadius: BorderRadius.circular(20),
        boxShadow: kElevationToShadow[2],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AnyImageView(
                imagePath: groceryList.imageUrl,
                height: 150,
                width: 100.sw,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              if (groceryList.isClaimed)
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Color(0xff22C55E),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: .min,
                      children: [
                        Icon(
                          Icons.group_outlined,
                          color: Colors.white,
                          size: 18,
                        ),
                        Gap(6),
                        Text(
                          'Claimed',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  groceryList.title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                Gap(5),
                Text(
                  groceryList.subtitle,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                ),
                Gap(16),
                Row(
                  children: [
                    RowDetails(
                      title: '${groceryList.itemsCount} items',
                      icon: Icons.shopping_cart_outlined,
                    ),
                    Gap(24),

                    RowDetails(
                      title: formattedDate,
                      icon: Icons.calendar_today_outlined,
                    ),
                  ],
                ),
                if (groceryList.isClaimed && groceryList.claimedBy != null) ...[
                  Gap(18),
                  Divider(thickness: 0.5),
                  Gap(12),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: groceryList.claimedBy,
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: .w800,
                          ),
                        ),
                        TextSpan(
                          text: ' is shopping',
                          style: TextStyle(color: Color(0xff475569)),
                        ),
                      ],
                    ),
                    style: TextStyle(fontSize: 17),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RowDetails extends StatelessWidget {
  final IconData? icon;
  final String title;
  const RowDetails({super.key, this.icon, required this.title});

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
