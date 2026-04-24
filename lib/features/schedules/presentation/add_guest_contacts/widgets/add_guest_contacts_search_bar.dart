import 'package:flutter/material.dart';

import '../../../../../shared/widgets/app_search_field.dart';
import '../../../../../core/constants/app_tokens.dart';
import '../../add_guest_colors.dart';
import '../../add_guest_metrics.dart';
import '../../add_guest_text_styles.dart';

class AddGuestContactsSearchBar extends StatelessWidget {
  const AddGuestContactsSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppSearchField(
      controller: controller,
      hintText: 'Search by name or number',
      backgroundColor: AppColors.surface,
      borderColor: AppColors.border,
      iconColor: AddGuestColors.inputHint,
      textStyle: AddGuestTextStyles.body,
      onChanged: onChanged,
      onClear: () {
        controller.clear();
        onChanged('');
      },
      showClearButton: true,
      height: 44,
      horizontalPadding: AddGuestMetrics.contentGap,
      borderRadius: AddGuestMetrics.inputRadius,
    );
  }
}
