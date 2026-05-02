import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_cubit.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_state.dart';

class ListInfoSection extends StatelessWidget {
  const ListInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddItemsCubit>();

    return BlocBuilder<AddItemsCubit, AddItemsState>(
      builder: (context, state) {
        return Column(
          children: [
            GestureDetector(
              onTap: () => cubit.pickListImage(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 150,
                  width: double.infinity,
                  color: Colors.grey.shade300,
                  child: cubit.imagePath != null
                      ? Image.file(
                          File(cubit.imagePath!),
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )
                      : const Center(child: Icon(Icons.image, size: 40)),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              onChanged: cubit.updateName,
              decoration: const InputDecoration(hintText: "List name"),
            ),

            const SizedBox(height: 12),

            TextField(
              maxLines: 3,
              onChanged: cubit.updateDescription,
              decoration: const InputDecoration(hintText: "Description"),
            ),
          ],
        );
      },
    );
  }
}
