import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../../data/contact_chat_mock_data.dart';
import '../../domain/contact_permission_item.dart';
import '../contact_colors.dart';
import '../contact_metrics.dart';
import '../contact_text_styles.dart';
import 'contact_timeline_badge.dart';

class ContactPermissionsCard extends StatelessWidget {
  const ContactPermissionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: ContactMetrics.contentGap),
          child: ContactTimelineBadge(icon: Icons.work_outline_rounded),
        ),
        const SizedBox(width: ContactMetrics.inlineGap),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(ContactMetrics.inlineGap),
            decoration: BoxDecoration(
              color: ContactColors.statusSurface,
              borderRadius: BorderRadius.circular(ContactMetrics.bubbleRadius),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PERMISSIONS STATUS',
                  style: ContactTextStyles.statusTitle,
                ),
                const SizedBox(height: ContactMetrics.contentGap),
                _PermissionItem(item: ContactChatMockData.permissionItems[0]),
                const SizedBox(height: ContactMetrics.compactGap),
                _PermissionItem(item: ContactChatMockData.permissionItems[1]),
                const SizedBox(height: ContactMetrics.compactGap),
                _PermissionItem(item: ContactChatMockData.permissionItems[2]),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PermissionItem extends StatelessWidget {
  const _PermissionItem({
    required this.item,
  });

  final ContactPermissionItem item;

  @override
  Widget build(BuildContext context) {
    final bool isGranted = item.statusType == ContactPermissionStatusType.granted;
    return Row(
      children: [
        Icon(
          isGranted ? Icons.check_circle_rounded : Icons.hourglass_bottom_rounded,
          size: 16,
          color: isGranted ? AppColors.success : AppColors.iconDisabled,
        ),
        const SizedBox(width: ContactMetrics.textGap),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: ContactTextStyles.permissionItem,
              children: [
                TextSpan(
                  text: item.label,
                  style: ContactTextStyles.permissionItemEmphasis,
                ),
                TextSpan(text: ' (${item.status})'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
