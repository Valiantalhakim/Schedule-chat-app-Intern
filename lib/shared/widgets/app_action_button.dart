import 'package:flutter/material.dart';

class AppActionButton extends StatelessWidget {
  const AppActionButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.backgroundColor,
    required this.borderRadius,
    required this.height,
    this.textStyle,
    this.shadowColor,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final Color backgroundColor;
  final double borderRadius;
  final double height;
  final TextStyle? textStyle;
  final Color? shadowColor;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final resolvedTextStyle =
        textStyle ?? Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Colors.white,
            );

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        shadowColor: shadowColor,
        elevation: shadowColor == null ? 0 : 8,
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius),
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(label, style: resolvedTextStyle, textAlign: TextAlign.center),
              ),
              if (icon != null) ...[
                const SizedBox(width: 16),
                icon!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
