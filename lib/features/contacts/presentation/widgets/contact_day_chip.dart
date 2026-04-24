import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../contact_colors.dart';
import '../contact_metrics.dart';

class ContactDayChip extends StatelessWidget {
  const ContactDayChip({
    super.key,
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: ContactColors.dayChip,
          borderRadius: BorderRadius.circular(ContactMetrics.chipRadius),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
