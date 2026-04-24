import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../../../../shared/widgets/app_search_field.dart';
import '../contact_metrics.dart';
import '../contact_text_styles.dart';

class ContactChatHeader extends StatelessWidget {
  const ContactChatHeader({
    super.key,
    required this.title,
    required this.isSearching,
    required this.searchController,
    required this.onSearchTap,
    required this.onClearSearch,
  });

  final String title;
  final bool isSearching;
  final TextEditingController searchController;
  final VoidCallback onSearchTap;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: ContactMetrics.avatarSize,
          height: ContactMetrics.avatarSize,
          decoration: const BoxDecoration(
            color: AppColors.borderSoft,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.person_rounded,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(width: ContactMetrics.inlineGap),
        Expanded(
          child: isSearching
              ? AppSearchField(
                  controller: searchController,
                  hintText: 'Search chat',
                  backgroundColor: AppColors.surface,
                  borderColor: AppColors.border,
                  iconColor: AppColors.iconMuted,
                  textStyle: ContactTextStyles.body,
                  autofocus: true,
                  onClear: onClearSearch,
                  showClearButton: true,
                  height: 40,
                )
              : Text(
                  title,
                  style: ContactTextStyles.topBarTitle,
                ),
        ),
        IconButton(
          onPressed: onSearchTap,
          icon: Icon(
            isSearching ? Icons.close_rounded : Icons.search_rounded,
            color: AppColors.iconMuted,
            size: 20,
          ),
        ),
        const SizedBox(width: ContactMetrics.inlineGap),
        const Icon(
          Icons.more_vert_rounded,
          color: AppColors.iconMuted,
          size: 20,
        ),
      ],
    );
  }
}
