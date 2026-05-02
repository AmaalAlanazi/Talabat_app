import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'package:talabat_app/core/extensions/context_extensions.dart';
import 'package:talabat_app/core/widgets/loading_widget.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_cubit.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_state.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/claim_button_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/edit_list_bottom_sheet.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/item_card_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_header_widget.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/share_show_bottom_sheet.dart';

class ListDetailsFeatureScreen extends HookWidget {
  final GroceryListEntity listData;

  const ListDetailsFeatureScreen({super.key, required this.listData});

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      context.read<ListDetailsCubit>().getItems(listData);
      return null;
    }, []);

    return BlocListener<ListDetailsCubit, ListDetailsState>(
      listener: (context, state) {
        if (state is ListDetailsDeleteSuccessState) {
          Navigator.of(context).pop();

          Navigator.of(context).pop();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('List deleted successfully'),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: Text(
            'List Details',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              onPressed: () {
                final cubit = context.read<ListDetailsCubit>();
                final state = cubit.state;
                if (state is ListDetailsSuccessState) {
                  context.showBottomSheet(
                    height: 40.h,
                    widget: BlocProvider.value(
                      value: cubit,
                      child: EditListBottomSheet(listData: state.listData),
                    ),
                  );
                }
              },
              icon: Icon(Icons.edit),
            ),
            IconButton(
              onPressed: () {
                final state = context.read<ListDetailsCubit>().state;

                if (state is ListDetailsSuccessState) {
                  context.showBottomSheet(
                    height: 40.h,
                    widget: ShareShowBottomSheet(users: state.users),
                  );
                }
              },
              icon: Icon(Icons.share_outlined),
            ),
          ],
          actionsPadding: EdgeInsets.symmetric(horizontal: 10),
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
                  final doneItems = state.items
                      .where((item) => item.status == ItemStatus.Done)
                      .length;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListDetailsHeaderWidget(
                        listTitle: state.listData.title,
                        listSubTitle: state.listData.subtitle,
                        totalItems: state.items.length,
                        itemDone: doneItems,
                      ),
                      Gap(15),

                      ClaimButtonWidget(
                        isClaimed: state.listData.isClaimed,
                        onTap: () {
                          context.read<ListDetailsCubit>().claimList(
                            state.listData.id,
                          );
                        },
                      ),
                      Gap(15),

                      Text(
                        'Items',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Gap(15),

                      if (state.items.isEmpty)
                        Center(child: Text('No Items in this list')),

                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: state.items.length,
                        separatorBuilder: (_, _) => Gap(15),
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          return ItemCardWidget(
                            item: item,
                            onStatusUpdate: (newStatus) {
                              context.read<ListDetailsCubit>().updateItemStatus(
                                item.id,
                                newStatus,
                              );
                            },
                          );
                        },
                      ),
                      Gap(10),
                    ],
                  );
                }

                if (state is ListDetailsErrorState) {
                  return Center(
                    child: Text(
                      state.message,
                      style: TextStyle(color: Colors.red),
                    ),
                  );
                }

                return SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}
