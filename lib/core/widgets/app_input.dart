import 'package:flutter/material.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class AppInput extends StatelessWidget {
  const AppInput({
    super.key,
    required this.hint,
    this.controller,
    required this.icon,
    this.obscureText = false,
  });

  final String hint;
  final TextEditingController? controller;
  final IconData icon;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColors.textPrimary.withAlpha(5),
        border: Border.all(color: AppColors.textPrimary.withAlpha(1)),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: Color.fromARGB(255, 47, 44, 44)),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: AppColors.textPrimary),
          prefixIcon: Icon(icon, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}