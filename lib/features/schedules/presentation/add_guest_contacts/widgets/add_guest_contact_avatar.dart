import 'package:flutter/material.dart';

import '../../../domain/add_guest_contact.dart';
import '../../add_guest_metrics.dart';

class AddGuestContactAvatar extends StatelessWidget {
  const AddGuestContactAvatar({
    super.key,
    required this.contact,
  });

  final AddGuestContact contact;

  @override
  Widget build(BuildContext context) {
    if (contact.initials != null) {
      return Container(
        width: AddGuestMetrics.avatarSize,
        height: AddGuestMetrics.avatarSize,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Color(0xFFDDE7FF),
          shape: BoxShape.circle,
        ),
        child: Text(
          contact.initials!,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xFF4E5D78),
          ),
        ),
      );
    }

    return Container(
      width: AddGuestMetrics.avatarSize,
      height: AddGuestMetrics.avatarSize,
      decoration: const BoxDecoration(
        color: Color(0xFFF1E7DD),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.person_rounded,
        color: Color(0xFF9A6B4F),
        size: 20,
      ),
    );
  }
}
