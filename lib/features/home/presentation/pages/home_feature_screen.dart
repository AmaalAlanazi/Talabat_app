import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:talabat_app/core/navigation/routers.dart';
import 'package:talabat_app/features/home/presentation/cubit/home_cubit.dart';

class HomeFeatureScreen extends StatelessWidget {
  const HomeFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<HomeCubit>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'My Grocery Lists',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
            Gap(5),
            Text(
              'Manage and share shopping lists',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black.withValues(alpha: 0.4),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.push(Routes.search);
            },
            icon: Icon(Icons.search, size: 30),
          ),
        ],
        toolbarHeight: 100,
        actionsPadding: EdgeInsets.all(10),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff4F46E5),
        shape: const CircleBorder(),
        onPressed: () {
          context.push(Routes.addItemList, extra: false);
        },
        child: const Icon(Icons.add, color: Colors.white, size: 34),
      ),

      body: Column(children: []),
    );
  }
}
