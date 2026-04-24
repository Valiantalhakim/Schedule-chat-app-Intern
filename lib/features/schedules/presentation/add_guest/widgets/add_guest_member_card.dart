import 'package:flutter/material.dart';

import '../../../../../core/constants/app_tokens.dart';
import '../../../domain/add_guest_member.dart';
import '../../add_guest_metrics.dart';
import '../../add_guest_text_styles.dart';
import 'add_guest_member_avatar.dart';

class AddGuestMemberCard extends StatelessWidget {
  const AddGuestMemberCard({
    super.key,
    required this.member,
    required this.onRemove,
  });

  final AddGuestMember member;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AddGuestMetrics.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AddGuestMetrics.cardRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          AddGuestMemberAvatar(member: member),
          const SizedBox(width: AddGuestMetrics.inlineGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name, style: AddGuestTextStyles.memberName),
                const SizedBox(height: AddGuestMetrics.microGap),
                Text(member.phoneNumber, style: AddGuestTextStyles.memberPhone),
              ],
            ),
          ),
          InkWell(
            onTap: onRemove,
            borderRadius: BorderRadius.circular(999),
            child: const Padding(
              padding: EdgeInsets.all(AddGuestMetrics.microGap),
              child: Icon(
                Icons.remove_circle,
                color: AppColors.danger,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
