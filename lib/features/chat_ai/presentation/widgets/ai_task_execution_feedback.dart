import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';

class AiTaskExecutionFeedback extends StatelessWidget {
  const AiTaskExecutionFeedback({
    super.key,
    required this.feedbackPrompt,
    required this.feedbackIcons,
    this.selectedFeedbackIndex,
    this.onFeedbackTap,
  });

  final String feedbackPrompt;
  final List<IconData> feedbackIcons;
  final int? selectedFeedbackIndex;
  final ValueChanged<int>? onFeedbackTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            feedbackPrompt,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(feedbackIcons.length, (index) {
            final isSelected = selectedFeedbackIndex == index;
            return InkWell(
              onTap: onFeedbackTap == null ? null : () => onFeedbackTap!(index),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.accentSoft
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(
                  feedbackIcons[index],
                  size: 18,
                  color: isSelected
                      ? const Color(0xFF2F6CE5)
                      : const Color(0xFF8A94A6),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
