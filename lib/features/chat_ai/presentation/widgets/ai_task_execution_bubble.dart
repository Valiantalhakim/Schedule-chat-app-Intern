import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import 'ai_task_execution_card.dart';
import 'ai_task_execution_feedback.dart';

class AiTaskExecutionBubble extends StatelessWidget {
  const AiTaskExecutionBubble({
    super.key,
    required this.message,
    required this.taskTitle,
    required this.taskDateLabel,
    required this.taskTimeLabel,
    this.timeLabel,
    this.label = 'AI',
    this.statusLabel = 'SCHEDULE CREATED',
    this.syncLabel = 'Google Calendar / Outlook Syncing...',
    this.feedbackPrompt = 'HOW WAS YOUR EXPERIENCE?',
    this.selectedFeedbackIndex,
    this.maxWidth = 280,
    this.feedbackIcons = const [
      Icons.sentiment_very_dissatisfied_rounded,
      Icons.sentiment_dissatisfied_rounded,
      Icons.sentiment_neutral_rounded,
      Icons.sentiment_satisfied_rounded,
      Icons.sentiment_very_satisfied_rounded,
    ],
    this.onFeedbackTap,
  });

  final String message;
  final String taskTitle;
  final String taskDateLabel;
  final String taskTimeLabel;
  final String? timeLabel;
  final String label;
  final String statusLabel;
  final String syncLabel;
  final String feedbackPrompt;
  final int? selectedFeedbackIndex;
  final double maxWidth;
  final List<IconData> feedbackIcons;
  final ValueChanged<int>? onFeedbackTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFC86A19),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    size: 14,
                    color: AppColors.textInverse,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: Color(0xFFC86A19),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFDDE5F1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      color: Color(0xFF2D3648),
                    ),
                  ),
                  const SizedBox(height: 14),
                  AiTaskExecutionCard(
                    statusLabel: statusLabel,
                    taskTitle: taskTitle,
                    taskDateLabel: taskDateLabel,
                    taskTimeLabel: taskTimeLabel,
                    syncLabel: syncLabel,
                  ),
                  const SizedBox(height: 16),
                  AiTaskExecutionFeedback(
                    feedbackPrompt: feedbackPrompt,
                    feedbackIcons: feedbackIcons,
                    selectedFeedbackIndex: selectedFeedbackIndex,
                    onFeedbackTap: onFeedbackTap,
                  ),
                ],
              ),
            ),
            if (timeLabel != null) ...[
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  timeLabel!,
                  style: AppTextTokens.timeLabel,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
