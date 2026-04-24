import 'package:flutter/material.dart';

import '../../../../../core/constants/app_tokens.dart';
import '../../../data/add_guest_mock_data.dart';
import '../../add_guest_colors.dart';
import '../../add_guest_metrics.dart';
import '../../add_guest_text_styles.dart';

class AddGuestPhoneInput extends StatelessWidget {
  const AddGuestPhoneInput({
    super.key,
    required this.controller,
    required this.onOpenContacts,
  });

  final TextEditingController controller;
  final VoidCallback onOpenContacts;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AddGuestMockData.phoneLabel,
          style: AddGuestTextStyles.sectionLabel,
        ),
        const SizedBox(height: AddGuestMetrics.compactGap),
        Container(
          padding: const EdgeInsets.only(
            left: AddGuestMetrics.inputPaddingHorizontal,
            right: AddGuestMetrics.inputPaddingHorizontal,
          ),
          decoration: BoxDecoration(
            color: AddGuestColors.inputSurface,
            borderRadius: BorderRadius.circular(AddGuestMetrics.inputRadius),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: AddGuestMockData.invitePhoneHint,
                    hintStyle: AddGuestTextStyles.inputValue,
                    border: InputBorder.none,
                    isCollapsed: true,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: AddGuestMetrics.inputPaddingVertical,
                    ),
                  ),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onOpenContacts,
                child: const Padding(
                  padding: EdgeInsets.only(left: AddGuestMetrics.textGap),
                  child: Icon(
                    Icons.contact_page_rounded,
                    color: AddGuestColors.inputHint,
                    size: AddGuestMetrics.inputTrailingIconSize,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
