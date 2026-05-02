import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';

class EditListBottomSheet extends HookWidget {
  final GroceryListEntity listData;

  const EditListBottomSheet({super.key, required this.listData});

  @override
  Widget build(BuildContext context) {
    final titleController = useTextEditingController(text: listData.title);
    final subtitleController = useTextEditingController(
      text: listData.subtitle,
    );

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Gap(20),
          TextField(
            controller: titleController,
            decoration: InputDecoration(
              labelText: 'List Title',
              border: OutlineInputBorder(),
            ),
          ),
          Gap(15),
          TextField(
            controller: subtitleController,
            decoration: InputDecoration(
              labelText: 'Description',
              border: OutlineInputBorder(),
            ),
          ),
          Gap(25),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    context.read<ListDetailsCubit>().deleteList(listData.id);
                  },
                  child: Text('Delete', style: TextStyle(fontWeight: .bold)),
                ),
              ),
              Gap(10),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    context.read<ListDetailsCubit>().updateListInfo(
                      listId: listData.id,
                      newTitle: titleController.text,
                      newSubtitle: subtitleController.text,
                    );
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Save Changes',
                    style: TextStyle(fontWeight: .bold),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
