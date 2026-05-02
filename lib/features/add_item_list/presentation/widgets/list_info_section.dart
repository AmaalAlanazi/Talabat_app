import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glass_kit/glass_kit.dart';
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
              child: GlassContainer.frostedGlass(
                height: 150,
                width: double.infinity,
                borderRadius: BorderRadius.circular(16),
                blur: 15,
                color: Colors.white.withValues(alpha: 0.05),
                child: cubit.imagePath != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(
                          File(cubit.imagePath!),
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      )
                    : const Center(
                        child: Icon(Icons.image, size: 40, color: Colors.white),
                      ),
              ),
            ),
            const SizedBox(height: 16),
            GlassContainer.frostedGlass(
              height: 55,
              borderRadius: BorderRadius.circular(14),
              blur: 15,
              color: Colors.white.withValues(alpha: 0.05),
              child: TextField(
                onChanged: cubit.updateName,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "List name",
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            GlassContainer.frostedGlass(
              height: 100,
              borderRadius: BorderRadius.circular(14),
              blur: 15,
              color: Colors.white.withValues(alpha: 0.05),
              child: TextField(
                maxLines: 3,
                onChanged: cubit.updateDescription,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Description",
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}