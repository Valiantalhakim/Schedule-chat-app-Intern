import 'package:flutter/material.dart';

import '../../../data/add_guest_mock_data.dart';
import '../../add_guest_metrics.dart';
import '../../add_guest_text_styles.dart';

class AddGuestIntroSection extends StatelessWidget {
  const AddGuestIntroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AddGuestMockData.pageTitle,
          style: AddGuestTextStyles.pageTitle,
        ),
        const SizedBox(height: AddGuestMetrics.textGap),
        Text(
          AddGuestMockData.pageDescription,
          style: AddGuestTextStyles.body,
        ),
      ],
    );
  }
}
