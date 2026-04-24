import 'package:flutter/material.dart';

import '../../../../../core/constants/app_tokens.dart';
import '../../../domain/add_guest_contact.dart';
import '../../add_guest_metrics.dart';
import '../../add_guest_text_styles.dart';
import 'add_guest_contact_tile.dart';

class AddGuestContactsList extends StatelessWidget {
  const AddGuestContactsList({
    super.key,
    required this.groupedContacts,
    required this.onContactTap,
  });

  final Map<String, List<AddGuestContact>> groupedContacts;
  final ValueChanged<AddGuestContact> onContactTap;

  @override
  Widget build(BuildContext context) {
    if (groupedContacts.isEmpty) {
      return Center(
        child: Text(
          'No contacts match your search.',
          style: AddGuestTextStyles.body,
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: groupedContacts.entries
          .map(
            (entry) => _ContactLetterGroup(
              letter: entry.key,
              children: entry.value
                  .map(
                    (contact) => AddGuestContactTile(
                      contact: contact,
                      onTap: () => onContactTap(contact),
                    ),
                  )
                  .toList(),
            ),
          )
          .toList(),
    );
  }
}

class _ContactLetterGroup extends StatelessWidget {
  const _ContactLetterGroup({
    required this.letter,
    required this.children,
  });

  final String letter;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AddGuestMetrics.contentGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            letter,
            style: AddGuestTextStyles.groupTitle.copyWith(
              color: const Color(0xFFA5BDEB),
            ),
          ),
          const SizedBox(height: AddGuestMetrics.compactGap),
          const Divider(
            height: 1,
            thickness: 1,
            color: AppColors.border,
          ),
          ...children,
        ],
      ),
    );
  }
}
