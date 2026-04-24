import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../home_colors.dart';
import '../home_text_styles.dart';

class HomeSectionLabel extends StatelessWidget {
  const HomeSectionLabel({
    super.key,
    required this.label,
    required this.showDot,
  });

  final String label;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showDot)
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: HomeColors.primary,
              shape: BoxShape.circle,
            ),
          ),
        if (showDot) const SizedBox(width: AppSpacing.s8),
        Text(label, style: HomeTextStyles.sectionLabel),
      ],
    );
  }
}
