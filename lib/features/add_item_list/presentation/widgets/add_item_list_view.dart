import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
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

    return BlocConsumer<AddItemsCubit, AddItemsState>(
      listener: (context, state) {
        if (state is AddItemsLoadingState) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(child: CircularProgressIndicator()),
          );
        } else if (state is AddItemsSuccessSaveState) {
          Navigator.pop(context);
          Navigator.pop(context, true);
        } else if (state is AddItemsErrorState) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        String? image;

        if (state is ItemsUpdatedState) {
          image = state.imagePath;
        }

        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text("Create List"),
            backgroundColor: const Color.fromARGB(255, 237, 231, 220),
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
                        Container(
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
                              color: const Color.fromARGB(255, 34, 31, 31)
                                  .withAlpha(23),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () => cubit.pickListImage(),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Container(
                                    height: 150,
                                    width: double.infinity,
                                    color: const Color.fromARGB(
                                      255,
                                      162,
                                      162,
                                      162,
                                    ),
                                    child: image != null
                                        ? Image.file(
                                            File(image),
                                            fit: BoxFit.cover,
                                          )
                                        : const Center(
                                            child: Icon(
                                              Icons.add_photo_alternate,
                                              size: 30,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "List Info",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Color.fromARGB(255, 15, 15, 15),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: AppColors.border.withAlpha(20),
                                ),
                                child: TextField(
                                  controller: nameController,
                                  style: const TextStyle(
                                      color: AppColors.textPrimary),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "List name",
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: AppColors.border.withAlpha(40),
                                ),
                                child: TextField(
                                  controller: descriptionController,
                                  maxLines: 3,
                                  style: const TextStyle(
                                      color: AppColors.textPrimary),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Description",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Gap(10),
                        const ItemsHeader(),
                        const Gap(8),
                        const ItemsList(),
                        const Gap(100),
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
      },
    );
  }
}