import 'package:flutter/material.dart';

import '../../../domain/add_guest_contact.dart';
import '../../add_guest_colors.dart';
import '../../add_guest_metrics.dart';
import '../../add_guest_text_styles.dart';
import 'add_guest_contact_avatar.dart';

class AddGuestContactTile extends StatelessWidget {
  const AddGuestContactTile({
    super.key,
    required this.contact,
    required this.onTap,
  });

  final AddGuestContact contact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AddGuestMetrics.inputRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AddGuestMetrics.contentGap),
        child: Row(
          children: [
            AddGuestContactAvatar(contact: contact),
            const SizedBox(width: AddGuestMetrics.inlineGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.name,
                    style: AddGuestTextStyles.memberName,
                  ),
                  const SizedBox(height: AddGuestMetrics.microGap),
                  Text(
                    contact.phoneNumber,
                    style: AddGuestTextStyles.memberPhone,
                  ),
                ],
              ),
            ),
            _SelectionBox(isSelected: contact.isSelected),
          ],
        ),
      ),
    );
  }
}

class _SelectionBox extends StatelessWidget {
  const _SelectionBox({
    required this.isSelected,
  });

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: isSelected ? AddGuestColors.accent : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isSelected ? AddGuestColors.accent : AddGuestColors.inputHint,
        ),
      ),
      child: isSelected
          ? const Icon(
              Icons.check_rounded,
              size: 16,
              color: Colors.white,
            )
          : null,
    );
  }
}
