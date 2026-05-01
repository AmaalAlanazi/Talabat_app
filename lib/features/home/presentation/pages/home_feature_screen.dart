import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/core/navigation/routers.dart';
import 'package:talabat_app/features/home/domain/entities/grocery_list_entity.dart';
import 'package:talabat_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:talabat_app/features/home/presentation/widgets/grocery_list_card_widget.dart';

class HomeFeatureScreen extends StatelessWidget {
  const HomeFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<HomeCubit>();

    final groceryLists = [
      GroceryListEntity(
        id: '1',
        imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e',
        title: 'Weekly Groceries',
        subtitle: 'Regular weekly shopping',
        itemsCount: 12,
        date: DateTime(2026, 4, 28),
        isClaimed: false,
      ),
      GroceryListEntity(
        id: '2',
        imageUrl:
            'https://images.unsplash.com/photo-1529692236671-f1f6cf9683ba',
        title: 'Party Supplies',
        subtitle: 'For Saturday dinner party',
        itemsCount: 8,
        date: DateTime(2026, 4, 29),
        isClaimed: true,
        claimedBy: 'Sarah',
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
      backgroundColor: AppColors.background,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'My Grocery Lists',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            Gap(5),
            Text(
              'Manage and share shopping lists',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary.withValues(alpha: 0.4),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.push(Routes.search);
            },
            icon: Icon(Icons.search, size: 30),
          ),
        ],
        toolbarHeight: 100,
        actionsPadding: EdgeInsets.all(10),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        shape: CircleBorder(),
        onPressed: () {
          context.push(Routes.addItemList, extra: false);
        },
        child: Icon(Icons.add, color: AppColors.surface, size: 34),
      ),

      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: groceryLists.length,
        separatorBuilder: (_, _) => Gap(15),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => context.push(Routes.listDetails),
            child: GroceryListCardWidget(groceryList: groceryLists[index]),
          );
        },
      ),
    );
  }
}
