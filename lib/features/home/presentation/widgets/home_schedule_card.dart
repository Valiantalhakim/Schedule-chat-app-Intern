import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../home_colors.dart';
import '../home_text_styles.dart';
import '../models/home_schedule_item.dart';

class HomeScheduleCard extends StatelessWidget {
  const HomeScheduleCard({
    super.key,
    required this.item,
  });

  final HomeScheduleItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 14, 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(item.title, style: HomeTextStyles.cardTitle),
                    ),
                    Text(item.timeLabel, style: HomeTextStyles.cardMeta),
                  ],
                ),
                const SizedBox(height: AppSpacing.s12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (item.showStatusDot)
                      Container(
                        width: 7,
                        height: 7,
                        margin: const EdgeInsets.only(top: 5, right: AppSpacing.s8),
                        decoration: const BoxDecoration(
                          color: HomeColors.primary,
                          shape: BoxShape.circle,
                        ),
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.only(top: 1, right: AppSpacing.s8),
                        child: Text(
                          '*',
                          style: TextStyle(
                            fontSize: 10,
                            color: HomeColors.primary,
                          ),
                        ),
                      ),
                    Expanded(
                      child: Text(
                        item.subtitle,
                        style: HomeTextStyles.cardSubtitle,
                      ),
                    ),
                  ],
                ),
                if (item.meta.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.s2),
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Text(
                      item.meta,
                      style: HomeTextStyles.cardSubtitle,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.s12),
                _ParticipantRow(
                  participants: item.participants,
                  avatarCount: item.avatarCount,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          const Padding(
            padding: EdgeInsets.only(top: 58),
            child: Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textMuted,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _ParticipantRow extends StatelessWidget {
  const _ParticipantRow({
    required this.participants,
    required this.avatarCount,
  });

  final List<String> participants;
  final int avatarCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (var index = 0; index < participants.length; index++)
            Positioned(
              left: index * 14,
              child: _AvatarBubble(
                label: participants[index],
                backgroundColor: _avatarColor(index),
                foregroundColor: AppColors.textInverse,
              ),
            ),
          if (avatarCount > 0)
            Positioned(
              left: participants.length * 14,
              child: _AvatarBubble(
                label: '+$avatarCount',
                backgroundColor: HomeColors.avatarCountSurface,
                foregroundColor: HomeColors.avatarCountText,
                isCount: true,
              ),
            ),
        ],
      ),
    );
  }

  Color _avatarColor(int index) {
    const colors = [
      Color(0xFF1A2532),
      Color(0xFF8B5D4A),
      Color(0xFF44526A),
      Color(0xFFBA7B51),
    ];
    return colors[index % colors.length];
  }
}

class _AvatarBubble extends StatelessWidget {
  const _AvatarBubble({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    this.isCount = false,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool isCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.surface,
          width: 1.4,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          fontSize: isCount ? 7 : 9,
          fontWeight: FontWeight.w700,
          color: foregroundColor,
        ),
      ),
    );
  }
}
