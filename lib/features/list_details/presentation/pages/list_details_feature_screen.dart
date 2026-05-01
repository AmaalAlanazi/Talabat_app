import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/claim_button_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/item_card_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_header_widget.dart';

class ListDetailsFeatureScreen extends StatelessWidget {
  const ListDetailsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<ListDetailsCubit>();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,

        title: Text('List Details', style: TextStyle(fontSize: 24)),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.share_outlined)),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        toolbarHeight: 100,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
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
                  color: AppColors.textPrimary,
                ),
              ),
              Gap(16),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: 10,
                separatorBuilder: (_, _) => Gap(15),
                itemBuilder: (context, index) {
                  return ItemCardWidget(
                    itemName: 'Milk',
                    itemDescription: '2L',
                    imagePath:
                        'https://images.unsplash.com/photo-1542838132-92c53300491e',
                  );
                },
              ),
              Gap(60),
            ],
          ),
        ),
      ),
    );
  }
}
