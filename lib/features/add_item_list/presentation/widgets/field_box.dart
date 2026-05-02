import 'package:flutter/material.dart';

import 'package:talabat_app/core/constants/app_colors.dart';


class FieldBox extends StatelessWidget {
  const FieldBox({super.key, required this.label, required this.controller});
  final String label;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(label),
        TextField(
          minLines: 3,
          maxLines: 5,
          controller: controller,
          decoration: InputDecoration(

            fillColor: AppColors.border.withAlpha(8),

            filled: true,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
