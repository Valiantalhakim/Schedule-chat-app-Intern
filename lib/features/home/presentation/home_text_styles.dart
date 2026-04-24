import 'package:flutter/material.dart';

import '../../../core/constants/app_tokens.dart';
import 'home_colors.dart';

class HomeTextStyles {
  const HomeTextStyles._();

  static const TextStyle pageTitle = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w700,
    color: HomeColors.primary,
  );

  static const TextStyle sectionLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w800,
    color: AppColors.textMuted,
    letterSpacing: 1.7,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle cardMeta = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w800,
    color: AppColors.textMuted,
    letterSpacing: 0.6,
  );

  static const TextStyle cardSubtitle = TextStyle(
    fontSize: 12,
    height: 1.45,
    color: AppColors.textSecondary,
  );

  static const TextStyle insightLabel = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.7,
    color: HomeColors.accent,
  );

  static const TextStyle insightBody = TextStyle(
    fontSize: 13,
    height: 1.45,
    color: AppColors.textPrimary,
  );

  static const TextStyle navLabel = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.5,
  );
}
