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
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade300,
                  image: cubit.imagePath != null
                      ? DecorationImage(
                          image: FileImage(File(cubit.imagePath!)),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: cubit.imagePath == null
                    ? const Icon(Icons.image, size: 40)
                    : null,
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              onChanged: cubit.updateName,
              decoration:
                  const InputDecoration(hintText: "List name"),
            ),

            const SizedBox(height: 12),

            TextField(
              maxLines: 3,
              onChanged: cubit.updateDescription,
              decoration:
                  const InputDecoration(hintText: "Description"),
            ),
          ],
        );
      },
    );
  }
}