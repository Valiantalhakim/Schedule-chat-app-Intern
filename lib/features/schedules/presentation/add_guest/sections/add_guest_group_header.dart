import 'package:flutter/material.dart';

import '../../../data/add_guest_mock_data.dart';
import '../../add_guest_text_styles.dart';

class AddGuestGroupHeader extends StatelessWidget {
  const AddGuestGroupHeader({
    super.key,
    required this.memberCount,
  });

  final int memberCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(AddGuestMockData.groupTitle, style: AddGuestTextStyles.groupTitle),
        ),
        Text(
          '$memberCount members',
          style: AddGuestTextStyles.groupMeta,
        ),
      ],
    );
  }
}
