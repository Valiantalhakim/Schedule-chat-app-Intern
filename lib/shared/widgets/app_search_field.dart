import 'package:flutter/material.dart';

import '../../core/constants/app_radius.dart';
import '../../core/constants/app_spacing.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.backgroundColor,
    required this.borderColor,
    required this.iconColor,
    required this.textStyle,
    this.hintStyle,
    this.onChanged,
    this.onClear,
    this.autofocus = false,
    this.height = 44,
    this.horizontalPadding = AppSpacing.s12,
    this.borderRadius = AppRadius.r12,
    this.showClearButton = false,
  });

  final TextEditingController controller;
  final String hintText;
  final Color backgroundColor;
  final Color borderColor;
  final Color iconColor;
  final TextStyle textStyle;
  final TextStyle? hintStyle;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final bool autofocus;
  final double height;
  final double horizontalPadding;
  final double borderRadius;
  final bool showClearButton;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            size: 18,
            color: iconColor,
          ),
          const SizedBox(width: AppSpacing.s8),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              autofocus: autofocus,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: hintStyle,
                border: InputBorder.none,
                isCollapsed: true,
              ),
              style: textStyle,
            ),
          ),
          if (showClearButton && controller.text.isNotEmpty)
            GestureDetector(
              onTap: onClear,
              child: Icon(
                Icons.close_rounded,
                size: 18,
                color: iconColor,
              ),
            ),
        ],
      ),
    );
  }
}
