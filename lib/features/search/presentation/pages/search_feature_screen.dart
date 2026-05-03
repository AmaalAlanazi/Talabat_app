import 'dart:async';

import 'package:any_image_view/any_image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

import 'package:talabat_app/features/search/presentation/cubit/search_cubit.dart';
import 'package:talabat_app/features/search/presentation/cubit/search_state.dart';

class SearchFeatureScreen extends HookWidget {
  const SearchFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();
    Timer? timer;
    final controllerSearch = useTextEditingController();

    controllerSearch.addListener(() async {
      if (timer != null) {
        timer!.cancel();
      }

      timer = Timer.periodic(Duration(milliseconds: 500), (timer) async {
        if (timer.tick == 1) {
          cubit.getSearchMethod(name: controllerSearch.text);
          timer.cancel();
        }
      });
    });
    return Scaffold(
      // appBar: AppBar(title: const Text('Search Items')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: .start,
                  children: [
                    BackButton(),
                    Expanded(
                      child: SearchBar(
                        elevation: .all(2),
                        controller: controllerSearch,
                      ),
                    ),
                  ],
                ),
                BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, state) {
                    switch (state) {
                      case SearchSuccessState _:
                        if (state.items.isEmpty) {
                          return Center(child: Text("No items found"));
                        }

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: state.items.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                childAspectRatio: 0.75,
                              ),
                          itemBuilder: (context, index) {
                            final item = state.items[index];

                            return GestureDetector(
                              onTap: () {
                                final matches = GoRouter.of(
                                  context,
                                ).routerDelegate.currentConfiguration.matches;

                                if (matches.length > 1) {
                                  final previousLocation =
                                      matches[matches.length - 2]
                                          .matchedLocation;

                                  if (previousLocation == '/addItemList') {
                                    context.pop(item);
                                  }
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: AppColors.textPrimary.withAlpha(10),
                                  border: Border.all(
                                    color: AppColors.textPrimary.withAlpha(10),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: AnyImageView(
                                          imagePath: item.imageUrl,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      item.nameAr,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: AppColors.textPrimary.withAlpha(
                                          200,
                                        ),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "ريال ${item.price}",
                                      style: TextStyle(
                                        color: AppColors.primary.withAlpha(200),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );

                      default:
                        return CircularProgressIndicator();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
