import 'package:flutter/material.dart';

import '../../../domain/add_guest_member.dart';
import '../../add_guest_metrics.dart';
import 'add_guest_intro_section.dart';
import 'add_guest_member_list_section.dart';
import 'add_guest_phone_input.dart';
import 'add_guest_top_bar.dart';

class AddGuestContent extends StatelessWidget {
  const AddGuestContent({
    super.key,
    required this.members,
    required this.phoneController,
    required this.onBack,
    required this.onOpenContacts,
    required this.onDone,
    required this.onRemoveMember,
  });

  final List<AddGuestMember> members;
  final TextEditingController phoneController;
  final VoidCallback onBack;
  final VoidCallback onOpenContacts;
  final VoidCallback onDone;
  final ValueChanged<AddGuestMember> onRemoveMember;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AddGuestMetrics.screenPaddingHorizontal,
        AddGuestMetrics.screenPaddingTop,
        AddGuestMetrics.screenPaddingHorizontal,
        AddGuestMetrics.screenPaddingBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AddGuestTopBar(
            onBack: onBack,
            onDone: onDone,
          ),
          const SizedBox(height: AddGuestMetrics.sectionGap),
          const AddGuestIntroSection(),
          const SizedBox(height: AddGuestMetrics.sectionGap),
          AddGuestPhoneInput(
            controller: phoneController,
            onOpenContacts: onOpenContacts,
          ),
          const SizedBox(height: AddGuestMetrics.sectionGap),
          AddGuestMemberListSection(
            members: members,
            onRemoveMember: onRemoveMember,
          ),
        ],
      ),
    );
  }
}
