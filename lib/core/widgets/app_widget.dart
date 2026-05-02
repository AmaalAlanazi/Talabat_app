import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:talabat_app/core/constants/app_colors.dart';
import 'app_card.dart';
import 'app_button.dart';
import 'app_input.dart';
import 'app_text.dart';

enum AppWidgetType { card, button, input, text }

class AppWidget extends StatelessWidget {
  final AppWidgetType type;
  final String? title;
  final String? hint;
  final Widget? child;
  final void Function()? onTap;
  final TextEditingController? controller;
  final IconData? icon;
  final bool obscureText;
  final FontWeight? fontWeight;
  final double? fontSize;
  final Color? color;
  final String? Function(String?)? validator;
  final bool isLoading;
  final int? maxLines;
  final TextOverflow? overflow;

  const AppWidget._({
    required this.type,
    this.title,
    this.hint,
    this.child,
    this.onTap,
    this.controller,
    this.icon,
    this.obscureText = false,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.validator,
    this.isLoading = false,
    this.maxLines,
    this.overflow,
  });

  factory AppWidget.card({required Widget child, String? title}) {
    return AppWidget._(
      type: AppWidgetType.card,
      title: title,
      child: child,
    );
  }

  factory AppWidget.button({
    required String title,
    void Function()? onTap,
    bool isLoading = false,
  }) {
    return AppWidget._(
      type: AppWidgetType.button,
      title: title,
      onTap: onTap,
      isLoading: isLoading,
    );
  }

  factory AppWidget.input({
    required String hint,
    TextEditingController? controller,
    required IconData icon,
    bool obscureText = false,
    String? Function(String?)? validator,
  }) {
    return AppWidget._(
      type: AppWidgetType.input,
      hint: hint,
      controller: controller,
      icon: icon,
      obscureText: obscureText,
      validator: validator,
    );
  }

  factory AppWidget.text({
    required String text,
    int? maxLines,
    TextOverflow? overflow,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
  }) {
    return AppWidget._(
      type: AppWidgetType.text,
      title: text,
      maxLines: maxLines,
      overflow: overflow,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case AppWidgetType.card:
        return AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (title != null) ...[
                AppText(
                  text: title!,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                Gap(10)
              ],
              child ?? const SizedBox(),
            ],
          ),
        );

      case AppWidgetType.button:
        return AppButton(
          title: title ?? "",
          onTap: onTap,
          isLoading: isLoading,
        );

      case AppWidgetType.input:
        return AppInput(
          hint: hint ?? "",
          controller: controller,
          icon: icon ?? Icons.text_fields,
          obscureText: obscureText,
        );

      case AppWidgetType.text:
        return AppText(
          text: title ?? "",
          fontSize: fontSize ?? 15,
          fontWeight: fontWeight ?? FontWeight.bold,
          color: color ?? AppColors.textPrimary,
        );
    }
  }
}