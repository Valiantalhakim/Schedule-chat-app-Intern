import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';

class SettingsSectionCard extends StatelessWidget {
  const SettingsSectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.s14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: AppColors.accent,
              ),
              const SizedBox(width: AppSpacing.s10),
              Text(
                title,
                style: AppTextTokens.sectionTitle,
              ),
              const Spacer(),
              if (trailing != null) ...[trailing!],
            ],
          ),
          const SizedBox(height: AppSpacing.s14),
          child,
        ],
      ),
    );
  }
}
