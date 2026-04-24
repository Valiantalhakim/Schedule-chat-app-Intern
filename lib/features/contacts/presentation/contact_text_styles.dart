import 'package:flutter/material.dart';

import '../../../core/constants/app_tokens.dart';
import 'contact_colors.dart';

class ContactTextStyles {
  const ContactTextStyles._();

  static const TextStyle topBarTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: ContactColors.titleAccent,
  );

  static const TextStyle body = TextStyle(
    fontSize: 15,
    height: 1.45,
    color: AppColors.textSecondary,
  );

  static const TextStyle composerHint = TextStyle(
    fontSize: 15,
    color: AppColors.textSecondary,
  );

  static const TextStyle sentMessage = TextStyle(
    fontSize: 15,
    height: 1.45,
    color: AppColors.textInverse,
  );

  static const TextStyle statusTitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.6,
    color: AppColors.accent,
  );

  static const TextStyle timeLabel = AppTextTokens.timeLabel;

  static const TextStyle linkLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textInverse,
  );

  static const TextStyle permissionItem = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const TextStyle permissionItemEmphasis = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
}
