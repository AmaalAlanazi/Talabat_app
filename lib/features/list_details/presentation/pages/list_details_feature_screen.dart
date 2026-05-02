import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/core/extensions/context_extensions.dart';
import 'package:talabat_app/core/widgets/loading_widget.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_state.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/claim_button_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/item_card_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_header_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_user_avtar_widget.dart';

class ListDetailsFeatureScreen extends StatelessWidget {
  const ListDetailsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<ListDetailsCubit>();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,

        title: Text(
          'List Details',
          style: TextStyle(fontSize: 24, fontWeight: .bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.showBottomSheet(
                height: 35.h,
                widget: Container(
                  width: 100.sw,
                  padding: EdgeInsets.all(16),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: 10,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 14,
                      mainAxisExtent: 86,
                    ),
                    itemBuilder: (context, index) {
                      return ListDetailsUserAvatarWidget(
                        userName: 'User ${index + 1}',
                      );
                    },
                  ),
                ),
              );
            },
            icon: Icon(Icons.share_outlined),
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: BlocBuilder<ListDetailsCubit, ListDetailsState>(
            builder: (context, state) {
              if (state is ListDetailsLoadingState) {
                return LoadingWidget();
              }

              if (state is ListDetailsSuccessState) {
                return Column(
                  spacing: 15,
                  crossAxisAlignment: .start,
                  children: [
                    ListDetailsHeaderWidget(
                      listTitle: 'Weekly Groceries',
                      listSubTitle: 'Regular weekly shopping',
                    ),
                    ClaimButtonWidget(isClaimed: false),
                    Text(
                      'Items',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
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
                    Gap(10),
                  ],
                );
              }
              if (state is ListDetailsErrorState) {
                return Center(child: Text(state.message));
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
