import 'package:flutter/material.dart';

import 'auth_colors.dart';

class AuthTextStyles {
  const AuthTextStyles._();

  static const TextStyle title = TextStyle(
    fontSize: 39,
    fontWeight: FontWeight.w800,
    height: 1.09,
    color: AuthColors.title,
    letterSpacing: -1.4,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w400,
    height: 1.45,
    color: AuthColors.subtitle,
  );

  static const TextStyle sectionLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.9,
    color: AuthColors.label,
  );

  static const TextStyle changeAction = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w700,
    color: AuthColors.accent,
  );

  static const TextStyle phoneCode = TextStyle(
    fontSize: 29,
    fontWeight: FontWeight.w700,
    color: AuthColors.title,
  );

  static const TextStyle phoneInput = TextStyle(
    fontSize: 31,
    fontWeight: FontWeight.w500,
    color: AuthColors.title,
    letterSpacing: -0.8,
  );

  static const TextStyle phoneHint = TextStyle(
    fontSize: 31,
    fontWeight: FontWeight.w500,
    color: AuthColors.hint,
    letterSpacing: -0.8,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static const TextStyle otpDescription = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AuthColors.otpText,
  );

  static const TextStyle otpInput = TextStyle(
    fontSize: 33,
    fontWeight: FontWeight.w700,
    color: AuthColors.title,
  );

  static const TextStyle otpHint = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AuthColors.dot,
  );

  static const TextStyle resendText = TextStyle(
    fontSize: 19,
    height: 1.4,
    color: AuthColors.mutedText,
  );
}
