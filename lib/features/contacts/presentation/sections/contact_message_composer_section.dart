import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../../data/contact_chat_mock_data.dart';
import '../contact_metrics.dart';
import '../contact_text_styles.dart';

class ContactMessageComposerSection extends StatelessWidget {
  const ContactMessageComposerSection({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onMicTap,
    required this.isListening,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onMicTap;
  final bool isListening;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ContactMetrics.inlineGap,
        vertical: ContactMetrics.contentGap,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(ContactMetrics.composerRadius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: onMicTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isListening
                    ? AppColors.accent.withValues(alpha: 0.12)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isListening ? Icons.mic_rounded : Icons.mic_none_rounded,
                color: isListening ? AppColors.accent : AppColors.iconMuted,
              ),
            ),
          ),
          const SizedBox(width: ContactMetrics.inlineGap),
          Expanded(
            child: TextField(
              controller: controller,
              textInputAction: TextInputAction.done,
              minLines: 1,
              maxLines: 6,
              keyboardType: TextInputType.multiline,
              scrollPhysics: const BouncingScrollPhysics(),
              decoration: const InputDecoration(
                hintText: ContactChatMockData.composerHint,
                hintStyle: ContactTextStyles.composerHint,
                border: InputBorder.none,
                isCollapsed: true,
              ),
              style: ContactTextStyles.body,
            ),
          ),
          GestureDetector(
            onTap: onSend,
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.accent,
              child: Icon(
                Icons.send_rounded,
                size: 18,
                color: AppColors.textInverse,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
