import 'package:flutter/material.dart';

import '../../../domain/add_guest_member.dart';
import '../../add_guest_metrics.dart';
import '../widgets/add_guest_member_card.dart';
import 'add_guest_group_header.dart';

class AddGuestMemberListSection extends StatelessWidget {
  const AddGuestMemberListSection({
    super.key,
    required this.members,
    required this.onRemoveMember,
  });

  final List<AddGuestMember> members;
  final ValueChanged<AddGuestMember> onRemoveMember;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AddGuestGroupHeader(memberCount: members.length),
        const SizedBox(height: AddGuestMetrics.contentGap),
        ...members.map(
          (member) => Padding(
            padding: const EdgeInsets.only(bottom: AddGuestMetrics.compactGap),
            child: AddGuestMemberCard(
              member: member,
              onRemove: () => onRemoveMember(member),
            ),
          ),
        ),
      ],
    );
  }
}
