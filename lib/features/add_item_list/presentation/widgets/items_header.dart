import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_cubit.dart';

class ItemsHeader extends StatelessWidget {
  const ItemsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Items",
          style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
        ),
        TextButton(
          onPressed: () {
            context.read<AddItemsCubit>().addItem();
          },
          child: Row(
            children: const [
              Icon(Icons.add, color: AppColors.textPrimary, size: 18),
             Gap(4),
              Text(
                "Add",
                style: TextStyle(color: AppColors.textPrimary),
              ),
            ],
          ),
        )
      ],
    );
  }
}