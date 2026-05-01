import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';

class ListDetailsFeatureScreen extends StatelessWidget {
  const ListDetailsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<ListDetailsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('ListDetails Feature Screen')),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
