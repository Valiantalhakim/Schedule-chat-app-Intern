import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../contact_metrics.dart';

class ContactTimelineBadge extends StatelessWidget {
  const ContactTimelineBadge({
    super.key,
    required this.icon,
  });

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(ContactMetrics.contentGap),
      ),
      child: Icon(
        icon,
        size: 13,
        color: AppColors.textInverse,
      ),
    );
  }
}
