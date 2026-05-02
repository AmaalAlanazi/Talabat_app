import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_cubit.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_state.dart';
import 'package:talabat_app/features/add_item_list/presentation/widgets/item_card.dart';
class ItemsList extends StatelessWidget {
  const ItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddItemsCubit, AddItemsState>(
      builder: (context, state) {
        if (state is! ItemsUpdatedState) return const SizedBox();

        final items = state.items;

        return Column(
          children: List.generate(
            items.length,
            (index) => ItemCard(
              item: items[index],
              index: index,
            ),
          ),
        );
      },
    );
  }
}