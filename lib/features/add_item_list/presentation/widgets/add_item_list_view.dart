import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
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
      appBar: AppBar(title: const Text("Create List")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocListener<AddItemsCubit, AddItemsState>(
          listener: (context, state) {
            if (state is AddItemsSuccessSaveState) {
              context.pop(true);
            }
          },
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      /// IMAGE
                      BlocBuilder<AddItemsCubit, AddItemsState>(
                        builder: (context, state) {
                          String? image;

                          if (state is ItemsUpdatedState) {
                            image = state.imagePath;
                          }

                          return GestureDetector(
                            onTap: () => cubit.pickListImage(),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                height: 150,
                                width: double.infinity,
                                color: Colors.grey.shade300,
                                child: image != null
                                    ? Image.file(
                                        File(image),
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      )
                                    : const Center(child: Icon(Icons.image)),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          hintText: "List name",
                        ),
                      ),

                      const SizedBox(height: 12),

                      TextField(
                        controller: descriptionController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          hintText: "Description",
                        ),
                      ),

                      const SizedBox(height: 20),

                      const ItemsHeader(),
                      const ItemsList(),
                    ],
                  ),
                ),
              ),

              const SaveButton(),
            ],
          ),
        ),
      ),
    );
  }
}
