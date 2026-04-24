import 'package:flutter/material.dart';

import '../../../core/constants/app_tokens.dart';
import 'add_guest_colors.dart';

class AddGuestTextStyles {
  const AddGuestTextStyles._();

  static final TextStyle topBarTitle = AppTextTokens.sectionTitle.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final TextStyle topBarAction = AppTextTokens.button.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AddGuestColors.accent,
  );

  static final TextStyle pageTitle = AppTextTokens.sectionTitle.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
  );

  static final TextStyle body = AppTextTokens.bodySecondary.copyWith(
    fontSize: 15,
    height: 1.45,
    color: AppColors.textSecondary,
  );

  static final TextStyle sectionLabel = AppTextTokens.label.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w800,
    letterSpacing: 1,
    color: AddGuestColors.label,
  );

  static final TextStyle inputValue = AppTextTokens.body.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AddGuestColors.inputHint,
  );

  static final TextStyle groupTitle = AppTextTokens.sectionTitle.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final TextStyle groupMeta = AppTextTokens.bodySecondary.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static final TextStyle memberName = AppTextTokens.body.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final TextStyle memberPhone = AppTextTokens.bodySecondary.copyWith(
    fontSize: 13,
    color: AppColors.textSecondary,
  );

  static final TextStyle navLabel = AppTextTokens.badge.copyWith(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
  );
}
