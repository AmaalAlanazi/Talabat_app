import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:talabat_app/core/widgets/bg_container.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_cubit.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_state.dart';
import 'package:talabat_app/features/add_item_list/presentation/widgets/items_header.dart';
import 'package:talabat_app/features/add_item_list/presentation/widgets/items_list.dart';
import 'package:talabat_app/features/add_item_list/presentation/widgets/save_button.dart';

class AddItemListView extends HookWidget {
  const AddItemListView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddItemsCubit>();

    final nameController = useTextEditingController();
    final descriptionController = useTextEditingController();

    useEffect(() {
      nameController.addListener(() {
        cubit.updateName(nameController.text);
      });
      descriptionController.addListener(() {
        cubit.updateDescription(descriptionController.text);
      });
      return null;
    }, []);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text("Create List"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BgContainer(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    BlocBuilder<AddItemsCubit, AddItemsState>(
                      builder: (context, state) {
                        String? image;

                        if (state is ItemsUpdatedState) {
                          image = state.imagePath;
                        }

                        return GestureDetector(
                          onTap: () => cubit.pickListImage(),
                          child: Container(
                            height: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.white.withOpacity(0.05),
                              border: Border.all(
                                  color:
                                      Colors.white.withOpacity(0.2)),
                            ),
                            child: image != null
                                ? ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(16),
                                    child: Image.file(
                                      File(image),
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  )
                                : const Center(
                                    child: Icon(Icons.image,
                                        color: Colors.white),
                                  ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.white.withOpacity(0.05),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.1)),
                      ),
                      child: TextField(
                        controller: nameController,
                        style:
                            const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "List name",
                          hintStyle: TextStyle(
                            color:
                                Colors.white.withOpacity(0.6),
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(
                                  horizontal: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.white.withOpacity(0.05),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.1)),
                      ),
                      child: TextField(
                        controller: descriptionController,
                        maxLines: 3,
                        style:
                            const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Description",
                          hintStyle: TextStyle(
                            color:
                                Colors.white.withOpacity(0.6),
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const ItemsHeader(),
                    const SizedBox(height: 8),
                    const ItemsList(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16),
                child: SaveButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}