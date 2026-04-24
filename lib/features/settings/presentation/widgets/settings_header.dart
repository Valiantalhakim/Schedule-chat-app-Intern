import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';

class SettingsHeader extends StatelessWidget {
  const SettingsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: const [
            CircleAvatar(
              radius: 10,
              backgroundColor: AppColors.neutralDark,
              child: Icon(
                Icons.person_rounded,
                size: 12,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 8),
            Text(
              'Settings',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s18),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.accentSoft,
                  width: 5,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x261865D9),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: const CircleAvatar(
                backgroundColor: Color(0xFF243246),
                child: Icon(
                  Icons.person,
                  size: 48,
                  color: Color(0xFFF1C49B),
                ),
              ),
            ),
            Positioned(
              right: 1,
              bottom: AppSpacing.s6,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 13,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s12),
        const Text(
          'Julian Dubois',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppColors.neutralDark,
          ),
        ),
        const SizedBox(height: AppSpacing.s2),
        const Text(
          'Enterprise Strategy Lead',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
