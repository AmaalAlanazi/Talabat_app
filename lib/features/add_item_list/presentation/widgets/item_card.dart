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
            child: Container(
              height: 110,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.grey.shade200,
                image: item.imagePath != null
                    ? DecorationImage(
                        image: FileImage(File(item.imagePath!)),
                        fit: BoxFit.cover,
                      )
                    : item.url != null
                    ? DecorationImage(
                        image: NetworkImage(item.url!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: item.imagePath == null && item.url == null
                  ? const Icon(Icons.image)
                  : null,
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
            key: ValueKey('${index}_${item.name}'),
            initialValue: item.name,
            onChanged: (v) => cubit.updateItem(index: index, name: v),
            decoration: const InputDecoration(hintText: "Item name"),
          ),
          const SizedBox(height: 8),
          TextFormField(
            initialValue: item.description,
            onChanged: (v) => cubit.updateItem(index: index, description: v),
            decoration: const InputDecoration(hintText: "Description"),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  key: ValueKey('${index}_${item.price}'),
                  initialValue: item.price?.toString(),
                  keyboardType: TextInputType.number,
                  onChanged: (v) =>
                      cubit.updateItem(index: index, price: double.tryParse(v)),
                  decoration: const InputDecoration(hintText: "Price"),
                ),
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
