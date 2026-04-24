import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import '../home_colors.dart';
import '../home_text_styles.dart';

class HomeAiInsightCard extends StatelessWidget {
  const HomeAiInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14),
        border: Border.all(color: AppColors.borderSoft),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('AI INSIGHT', style: HomeTextStyles.insightLabel),
              ),
              Icon(
                Icons.lightbulb_rounded,
                size: 16,
                color: HomeColors.accent,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.s8),
          Text.rich(
            TextSpan(
              style: HomeTextStyles.insightBody,
              children: [
                TextSpan(text: 'You have '),
                TextSpan(
                  text: '3 active',
                  style: TextStyle(
                    color: HomeColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: " event threads. I'm\nwaiting for 2 more responses for the\n\"Team Dinner\".",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
