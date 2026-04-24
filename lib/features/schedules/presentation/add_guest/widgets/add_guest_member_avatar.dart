import 'package:flutter/material.dart';

import '../../../../../core/constants/app_tokens.dart';
import '../../../domain/add_guest_member.dart';
import '../../add_guest_colors.dart';
import '../../add_guest_metrics.dart';

class AddGuestMemberAvatar extends StatelessWidget {
  const AddGuestMemberAvatar({
    super.key,
    required this.member,
  });

  final AddGuestMember member;

  @override
  Widget build(BuildContext context) {
    if (member.initials != null) {
      return Container(
        width: AddGuestMetrics.avatarSize,
        height: AddGuestMetrics.avatarSize,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Color(0xFFFFD8C8),
          shape: BoxShape.circle,
        ),
        child: Text(
          member.initials!,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      );
    }

    return Container(
      width: AddGuestMetrics.avatarSize,
      height: AddGuestMetrics.avatarSize,
      decoration: const BoxDecoration(
        color: Color(0xFFD9E2F7),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.person_rounded,
        color: AddGuestColors.accent,
        size: AddGuestMetrics.navIconSize,
      ),
    );
  }
}
