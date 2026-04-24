import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../contact_metrics.dart';
import '../contact_text_styles.dart';

class ContactReceivedBubble extends StatelessWidget {
  const ContactReceivedBubble({
    super.key,
    required this.message,
    required this.timeLabel,
  });

  final String message;
  final String timeLabel;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                constraints: const BoxConstraints(maxWidth: 220),
                padding: const EdgeInsets.all(ContactMetrics.inlineGap),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(ContactMetrics.bubbleRadius),
                ),
                child: Text(
                  message,
                  style: ContactTextStyles.body,
                ),
              ),
              const SizedBox(height: ContactMetrics.microGap),
              Padding(
                padding: const EdgeInsets.only(right: ContactMetrics.microGap),
                child: Text(
                  timeLabel,
                  style: ContactTextStyles.timeLabel,
                ),
              ),
            ],
          ),
          const SizedBox(width: ContactMetrics.bubbleSenderGap),
          Padding(
            padding: const EdgeInsets.only(top: ContactMetrics.textGap),
            child: Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Color(0xFFE5D3C7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_rounded,
                size: 18,
                color: Color(0xFF7A4F3A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
