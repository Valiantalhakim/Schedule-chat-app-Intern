import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../contact_colors.dart';
import '../contact_metrics.dart';
import '../contact_text_styles.dart';
import 'contact_timeline_badge.dart';

class ContactSentBubble extends StatelessWidget {
  const ContactSentBubble({
    super.key,
    required this.message,
    required this.timeLabel,
    this.linkLabel,
  });

  final String message;
  final String timeLabel;
  final String? linkLabel;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: ContactMetrics.textGap),
            child: ContactTimelineBadge(icon: Icons.work_outline_rounded),
          ),
          const SizedBox(width: ContactMetrics.bubbleSenderGap),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: const BoxConstraints(maxWidth: 240),
                padding: const EdgeInsets.all(ContactMetrics.inlineGap),
                decoration: BoxDecoration(
                  color: ContactColors.sentBubble,
                  borderRadius: BorderRadius.circular(ContactMetrics.bubbleRadius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message,
                      style: ContactTextStyles.sentMessage,
                    ),
                    if (linkLabel != null) ...[
                      const SizedBox(height: ContactMetrics.contentGap),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: ContactMetrics.contentGap,
                          vertical: ContactMetrics.contentGap,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0x339CD0FF),
                          borderRadius: BorderRadius.circular(
                            ContactMetrics.contentGap,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                linkLabel!,
                                style: ContactTextStyles.linkLabel,
                              ),
                            ),
                            const Icon(
                              Icons.open_in_new_rounded,
                              color: AppColors.textInverse,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: ContactMetrics.microGap),
              Padding(
                padding: const EdgeInsets.only(left: ContactMetrics.microGap),
                child: Text(
                  timeLabel,
                  style: ContactTextStyles.timeLabel,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
