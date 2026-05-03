import 'package:any_image_view/any_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class ItemCardWidget extends StatelessWidget {
  final GroceryItemEntity item;
  final Function(ItemStatus) onStatusUpdate;

  const ItemCardWidget({
    super.key,
    required this.item,
    required this.onStatusUpdate,
  });

  @override
  Widget build(BuildContext context) {
    if (item.status != ItemStatus.Pending) {
      final isPurchased = item.status == ItemStatus.Done;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isPurchased
              ? const Color(0xffDCFCE7)
              : const Color(0xffFEE2E2),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isPurchased ? AppColors.success : AppColors.error,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isPurchased ? Icons.check_circle_outline : Icons.highlight_off,
              color: isPurchased ? AppColors.success : AppColors.error,
            ),
            const Gap(10),
            Expanded(
              child: Text(
                isPurchased
                    ? '${item.name} is purchased'
                    : '${item.name} is Not Available',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isPurchased
                      ? const Color(0xff104624)
                      : const Color(0xff991B1B),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: kElevationToShadow[2],
      ),
      child: Column(
        children: [
          Row(
            children: [
              AnyImageView(
                imagePath: item.imageUrl,
                height: 70,
                width: 70,
                borderRadius: BorderRadius.circular(10),
              ),
              const Gap(15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Quantity: ${item.quantity}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              _StatusBadge(title: 'Pending'),
            ],
          ),
          const Gap(20),
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  title: 'Mark Done',
                  color: AppColors.success.withValues(alpha: 0.2),
                  onTap: () => onStatusUpdate(ItemStatus.Done),
                  textColor: AppColors.successText,
                ),
              ),
              const Gap(10),
              Expanded(
                child: _ActionButton(
                  title: 'Not Available',
                  color: AppColors.error.withValues(alpha: 0.2),
                  onTap: () => onStatusUpdate(ItemStatus.Not_Available),
                  textColor: AppColors.errorText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String title;

  const _StatusBadge({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xffF1F5F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(color: AppColors.textHint, fontSize: 12),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String title;
  final Color color;
  final Color textColor;
  final void Function()? onTap;

  const _ActionButton({
    required this.title,
    required this.color,
    required this.textColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        alignment: .center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
