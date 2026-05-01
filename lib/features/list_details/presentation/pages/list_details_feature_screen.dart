import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';

class ListDetailsFeatureScreen extends StatelessWidget {
  const ListDetailsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<ListDetailsCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('List Details', style: TextStyle(fontSize: 24)),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.share_outlined))
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        toolbarHeight: 100,
      ),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
