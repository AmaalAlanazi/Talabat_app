import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/core/extensions/context_extensions.dart';
import 'package:talabat_app/core/widgets/loading_widget.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_state.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/claim_button_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/item_card_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_header_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_user_avtar_widget.dart';

class ListDetailsFeatureScreen extends HookWidget {
  final GroceryListEntity listData;

  const ListDetailsFeatureScreen({super.key, required this.listData});

  @override
  Widget build(BuildContext context) {
    // نستخدم useEffect لمناداة البيانات مرة واحدة عند تشغيل الصفحة
    useEffect(() {
      context.read<ListDetailsCubit>().getItems(listData);
      return null;
    }, []);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          'List Details',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.showBottomSheet(
                height: 35.h,
                widget: Container(
                  width: 100.sw,
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: 10,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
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
            icon: const Icon(Icons.share_outlined),
          ),
        ],
        actionsPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: BlocBuilder<ListDetailsCubit, ListDetailsState>(
            builder: (context, state) {
              if (state is ListDetailsLoadingState) {
                return const LoadingWidget();
              }

              if (state is ListDetailsSuccessState) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListDetailsHeaderWidget(
                      listTitle: state.listData.title,
                      listSubTitle: state.listData.subtitle,
                    ),
                    const Gap(15),

                    ClaimButtonWidget(isClaimed: state.listData.isClaimed),
                    const Gap(15),

                    const Text(
                      'Items',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Gap(15),

                    if (state.items.isEmpty)
                      Center(child: Text('No Items in this list')),

                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: state.items.length,
                      separatorBuilder: (_, _) => const Gap(15),
                      itemBuilder: (context, index) {
                        final item = state.items[index];
                        return ItemCardWidget(
                          itemName: item.name,
                          itemDescription: item.quantity,
                          imagePath: item.imageUrl,
                        );
                      },
                    ),
                    const Gap(10),
                  ],
                );
              }

              if (state is ListDetailsErrorState) {
                return Center(
                  child: Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
