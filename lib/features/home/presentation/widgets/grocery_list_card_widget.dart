import 'package:any_image_view/any_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/features/home/domain/entities/grocery_list_entity.dart';
import 'package:talabat_app/features/home/presentation/widgets/row_details_widget.dart';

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
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kElevationToShadow[2],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Stack(
            children: [
              AnyImageView(
                imagePath: groceryList.imageUrl,
                height: 150,
                width: 100.sw,
                fit: .cover,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              if (groceryList.isClaimed)
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: .min,
                      children: [
                        Icon(
                          Icons.group_outlined,
                          color: AppColors.surface,
                          size: 18,
                        ),
                        Gap(6),
                        Text(
                          'Claimed',
                          style: TextStyle(
                            color: AppColors.surface,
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
                    color: AppColors.textPrimary,
                  ),
                ),
                Gap(5),
                Text(
                  groceryList.subtitle,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
                Gap(16),
                Row(
                  children: [
                    RowDetailsWidget(
                      title: '${groceryList.itemsCount} items',
                      icon: Icons.shopping_cart_outlined,
                    ),
                    Gap(24),

                    RowDetailsWidget(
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
                            color: AppColors.success,
                            fontWeight: .w800,
                          ),
                        ),
                        TextSpan(
                          text: ' is shopping',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    style: TextStyle(fontSize: 15),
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
