import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import 'settings_section_card.dart';

class SettingsConnectionsSection extends StatelessWidget {
  const SettingsConnectionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSectionCard(
      icon: Icons.auto_awesome_rounded,
      title: 'Connections',
      trailing: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s8,
          vertical: AppSpacing.s4,
        ),
        decoration: BoxDecoration(
          color: AppColors.warningSoft,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          'SYNCED',
          style: AppTextTokens.badge.copyWith(
            color: AppColors.warning,
          ),
        ),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.s14),
        decoration: BoxDecoration(
          color: AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(AppRadius.r12),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.s10),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.calendar_month_outlined,
                size: 18,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Google\nCalendar',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Last synced 2m\nago',
                    style: AppTextTokens.bodySecondary.copyWith(
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'Manage',
                style: AppTextTokens.button.copyWith(
                  fontSize: 12,
                  color: AppColors.accent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
