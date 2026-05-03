import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/core/navigation/routers.dart';
import 'package:talabat_app/core/widgets/loading_widget.dart';
import 'package:talabat_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:talabat_app/features/home/presentation/cubit/home_state.dart';
import 'package:talabat_app/features/home/presentation/widgets/grocery_list_card_widget.dart';


class HomeFeatureScreen extends StatelessWidget {
  const HomeFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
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
              style: TextStyle(fontSize: 34, fontWeight: .bold),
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
            icon: Icon(Icons.search, size: 35),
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

      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          await context.read<HomeCubit>().getGroceryListsMethod();
        },
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoadingState) {
              return LoadingWidget();
            }

            if (state is HomeErrorState) {
              return Center(child: Text(state.message));
            }

            if (state is HomeSuccessState) {
              if (state.groceryLists.isEmpty) {
                return Center(child: Text('No List Yet'));
              }

              return ListView.separated(
                padding: EdgeInsets.all(16),
                itemCount: state.groceryLists.length,
                separatorBuilder: (_, _) => Gap(15),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () => context.push(
                      Routes.listDetails,
                      extra: state.groceryLists[index],
                    ),
                    child: GroceryListCardWidget(
                      groceryList: state.groceryLists[index],
                    ),
                  );
                },
              );
            }

            return SizedBox();
          },
        ),
      ),

    );
  }
}
