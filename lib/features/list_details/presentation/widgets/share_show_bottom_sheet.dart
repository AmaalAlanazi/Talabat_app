import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:talabat_app/core/extensions/context_extensions.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';
import 'package:talabat_app/features/list_details/presentation/widgets/list_details_user_avatar_widget.dart';

class ShareShowBottomSheet extends StatelessWidget {
  final List<UserEntity> users;

  const ShareShowBottomSheet({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.sw,
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'Share List With',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Gap(20),
          Expanded(
            child: users.isEmpty
                ? Center(child: Text('No users found'))
                : GridView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: users.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 14,
                      mainAxisExtent: 90,
                    ),
                    itemBuilder: (context, index) {
                      final user = users[index];
                      return ListDetailsUserAvatarWidget(
                        userName: user.name,
                        onTap: () {
                          Navigator.pop(context);
                          context.showSnackBar(
                            'Shared successfully with ${user.name}',
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
