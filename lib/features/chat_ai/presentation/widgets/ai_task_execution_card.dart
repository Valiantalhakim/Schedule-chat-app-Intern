import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import 'ai_task_execution_meta_row.dart';

class AiTaskExecutionCard extends StatelessWidget {
  const AiTaskExecutionCard({
    super.key,
    required this.statusLabel,
    required this.taskTitle,
    required this.taskDateLabel,
    required this.taskTimeLabel,
    required this.syncLabel,
  });

  final String statusLabel;
  final String taskTitle;
  final String taskDateLabel;
  final String taskTimeLabel;
  final String syncLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  statusLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                    color: Color(0xFF4B77EA),
                  ),
                ),
              ),
              const Icon(
                Icons.check_circle_rounded,
                size: 16,
                color: Color(0xFF2F6CE5),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            taskTitle,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          AiTaskExecutionMetaRow(
            icon: Icons.calendar_month_outlined,
            label: taskDateLabel,
          ),
          const SizedBox(height: 6),
          AiTaskExecutionMetaRow(
            icon: Icons.access_time_rounded,
            label: taskTimeLabel,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4EBFF),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: const [
                    Icon(
                      Icons.person_rounded,
                      size: 12,
                      color: Color(0xFF2F6CE5),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '0',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2F6CE5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  syncLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    fontStyle: FontStyle.italic,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
