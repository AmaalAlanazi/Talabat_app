import 'package:flutter/material.dart';
import 'package:talabat_app/core/constants/app_colors.dart';

class AuthTabItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const AuthTabItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.white.withValues(alpha: 0.14)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color:const Color.fromARGB(255, 17, 18, 21).withValues(alpha: 3),
                fontWeight: isSelected ? .bold : .w500,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
