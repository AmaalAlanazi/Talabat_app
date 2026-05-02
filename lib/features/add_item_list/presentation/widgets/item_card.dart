import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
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
    final controller = TextEditingController(text: item.name ?? "");
    final cubit = context.watch<AddItemsCubit>();

    return Container(
      key: ValueKey(index),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.textPrimary.withAlpha(7),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: const Color.fromARGB(255, 34, 31, 31).withAlpha(23),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => cubit.pickItemImage(index),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                height: 120,
                width: double.infinity,
                color: const Color.fromARGB(255, 171, 170, 170),
                child: item.imagePath != null
                    ? Image.file(File(item.imagePath!), fit: BoxFit.fill)
                    : item.url != null
                    ? Image.network(item.url!, fit: BoxFit.fill)
                    : const Center(child: Icon(Icons.image)),
              ),
            ),
          ),
          const SizedBox(height: 14),
          InkWell(
            onTap: () async {
              final result = await context.push(Routes.search);
              if (result is SearchEntity) {
                cubit.selectItemFromMenu(index: index, item: result);
              }
            },
            child: Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.primary.withAlpha(30),
                border: Border.all(color: AppColors.primary),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Select from Menu",
                      style: const TextStyle(color: AppColors.primary),
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, color: AppColors.primary),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.border.withAlpha(40),
            ),
            child: TextFormField(
              controller: controller,
              onChanged: (value) => cubit.updateItem(index: index, name: value),
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                hintText: "Item name",
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.border.withAlpha(40),
            ),
            child: TextFormField(
              initialValue: item.notes,
              onChanged: (value) =>
                  cubit.updateItem(index: index, notes: value),
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                hintText: "Notes",
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.textPrimary.withAlpha(15),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        final current = int.tryParse(item.quantity ?? "1") ?? 1;
                        final newValue = current > 1 ? current - 1 : 1;
                        cubit.updateItem(
                          index: index,
                          quantity: newValue.toString(),
                        );
                      },
                      icon: const Icon(
                        Icons.remove,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      item.quantity ?? "1",
                      style: const TextStyle(color: AppColors.textPrimary),
                    ),
                    IconButton(
                      onPressed: () {
                        final current = int.tryParse(item.quantity ?? "1") ?? 1;
                        final newValue = current + 1;
                        cubit.updateItem(
                          index: index,
                          quantity: newValue.toString(),
                        );
                      },
                      icon: const Icon(Icons.add, color: AppColors.textPrimary),
                    ),
                  ],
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
