import 'package:flutter/material.dart';

import 'package:talabat_app/core/constants/app_colors.dart';

import 'package:flutter/services.dart';


class FieldTitle extends StatelessWidget {
  const FieldTitle({
    super.key,
    required this.hintText,
    required this.label,
    this.controller,
  });
  final String hintText;
  final String label;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,

      children: [
        Text(label),
        TextField(
          minLines: 1,
          maxLines: 1,
          controller: controller,
          decoration: InputDecoration(

            fillColor: AppColors.border.withAlpha(8),

            filled: true,
            border: UnderlineInputBorder(),
            hintText: hintText,
          ),
        ),
      ],
    );
  }
}
