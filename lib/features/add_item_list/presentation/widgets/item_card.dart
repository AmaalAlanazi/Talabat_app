import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talabat_app/core/navigation/routers.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_cubit.dart';
import 'package:talabat_app/features/search/domain/entities/search_entity.dart';

class ItemCard extends StatelessWidget {
  final ItemInsert item;
  final int index;

  const ItemCard({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<AddItemsCubit>();

    return Container(
      key: ValueKey(index),

      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(7), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
         GestureDetector(
  onTap: () => cubit.pickItemImage(index),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(14),
    child: Container(
      height: 110,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: item.imagePath != null
          ? Image.file(
              File(item.imagePath!),
              fit: BoxFit.cover,
              width: double.infinity,
            )
          : item.url != null
              ? Image.network(
                  item.url!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                )
              : const Center(
                  child: Icon(Icons.image),
                ),
    ),
  ),
),
          const SizedBox(height: 10),
          InkWell(
            onTap: () async {
              final result = await context.push(Routes.search);

              if (result is SearchEntity) {
                cubit.selectItemFromMenu(index: index, item: result);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange),
                color: Colors.orange.withAlpha(3),
              ),
              child: const Center(child: Text("Select from Menu")),
            ),
          ),
          const SizedBox(height: 10),
        TextFormField(
           key: ValueKey(item.name),
  initialValue: item.name,
  onChanged: (v) => cubit.updateItem(index: index, name: v),
  decoration: const InputDecoration(hintText: "Item name"),
),

const SizedBox(height: 8),


TextFormField(
  initialValue: item.notes,
  onChanged: (v) => cubit.updateItem(index: index, notes: v),
  decoration: const InputDecoration(hintText: "Notes"),
),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: 
Row(
  children: [
    IconButton(
      onPressed: () {
        final current = int.tryParse(item.quantity ?? "0") ?? 0;
        final newValue = current > 0 ? current - 1 : 0;

        cubit.updateItem(
          index: index,
          quantity: newValue.toString(),
        );
      },
      icon: const Icon(Icons.remove),
    ),

    Text(item.quantity ?? "0"),

    IconButton(
      onPressed: () {
        final current = int.tryParse(item.quantity ?? "0") ?? 0;
        final newValue = current + 1;

        cubit.updateItem(
          index: index,
          quantity: newValue.toString(),
        );
      },
      icon: const Icon(Icons.add),
    ),
  ],
)
              ),
              IconButton(
                onPressed: () => cubit.removeItem(index),
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
