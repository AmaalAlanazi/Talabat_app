import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talabat_app/core/widgets/app_button.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_cubit.dart';

class SaveButton extends StatelessWidget {
  const SaveButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      title: "Create List",
      onTap: () async{
          await context.read<AddItemsCubit>().save(); 
        // context.pop(true);
      },
    );
  }
}