import 'package:flutter/material.dart';

import '../../../data/add_guest_mock_data.dart';
import '../../add_guest_metrics.dart';
import '../../add_guest_text_styles.dart';

class AddGuestTopBar extends StatelessWidget {
  const AddGuestTopBar({
    super.key,
    required this.onBack,
    required this.onDone,
  });

  final VoidCallback onBack;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onBack,
          borderRadius: BorderRadius.circular(AddGuestMetrics.topBarBackIconSize),
          child: const Padding(
            padding: EdgeInsets.all(4),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: AddGuestMetrics.topBarBackIconSize,
            ),
          ),
        ),
        const SizedBox(width: AddGuestMetrics.inlineGap),
        Expanded(
          child: Text(AddGuestMockData.topBarTitle, style: AddGuestTextStyles.topBarTitle),
        ),
        TextButton(
          onPressed: onDone,
          child: Text(
            AddGuestMockData.topBarAction,
            style: AddGuestTextStyles.topBarAction,
          ),
        ),
      ],
    );
  }
}
