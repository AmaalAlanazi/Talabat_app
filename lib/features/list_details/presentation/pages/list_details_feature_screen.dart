import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/claim_button_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_header_widget.dart';

class ListDetailsFeatureScreen extends StatelessWidget {
  const ListDetailsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<ListDetailsCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('List Details', style: TextStyle(fontSize: 24)),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.share_outlined)),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        toolbarHeight: 100,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ListDetailsHeaderWidget(
            listTitle: 'Weekly Groceries',
            listSubTitle: 'Regular weekly shopping',
          ),
          Gap(15),
          ClaimButtonWidget(isClaimed: false),
          Gap(20),
          Text(
            'Items',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xff0F172A),
            ),
          ),
          Gap(16),
          
        ],
      ),
    );
  }
}
