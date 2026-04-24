import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../shared/widgets/app_search_field.dart';
import '../home_colors.dart';
import '../home_text_styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.isSearching,
    required this.searchController,
    required this.onProfileTap,
    required this.onSearchTap,
    required this.onClearSearch,
  });

  final bool isSearching;
  final TextEditingController searchController;
  final VoidCallback onProfileTap;
  final VoidCallback onSearchTap;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ProfileAvatar(onTap: onProfileTap),
        const SizedBox(width: AppSpacing.s10),
        Expanded(
          child: isSearching
              ? AppSearchField(
                  controller: searchController,
                  hintText: 'Search schedules',
                  backgroundColor: AppColors.surface,
                  borderColor: AppColors.borderSoft,
                  iconColor: AppColors.iconMuted,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                  ),
                  autofocus: true,
                  onClear: onClearSearch,
                  showClearButton: true,
                  height: 40,
                )
              : const Text(
                  'My Schedules',
                  style: HomeTextStyles.pageTitle,
                ),
        ),
        IconButton(
          onPressed: onSearchTap,
          icon: Icon(
            isSearching ? Icons.close_rounded : Icons.search_rounded,
            size: 21,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: HomeColors.profileAvatar,
        ),
        alignment: Alignment.center,
        child: const Text(
          'A',
          style: TextStyle(
            color: AppColors.textInverse,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
