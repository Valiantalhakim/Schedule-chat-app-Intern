import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../shared/widgets/app_action_button.dart';
import '../auth_colors.dart';
import '../auth_text_styles.dart';
import '../controllers/auth_controller.dart';
import 'auth_layout.dart';

class AuthOtpSection extends StatelessWidget {
  const AuthOtpSection({
    super.key,
    required this.controller,
    required this.onChangePhone,
    required this.onVerify,
  });

  final AuthController controller;
  final VoidCallback onChangePhone;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Expanded(
              child: Text(
                'Verify Identity',
                style: AuthTextStyles.title,
              ),
            ),
            SizedBox(width: context.authScale(AppSpacing.s12)),
            GestureDetector(
              onTap: onChangePhone,
              child: const Text('Change', style: AuthTextStyles.changeAction),
            ),
          ],
        ),
        SizedBox(height: context.authScale(AppSpacing.s24)),
        Text(
          'Enter the 6-digit code sent to ${_formatPhone(controller.selectedCountry.code, controller.phoneNumber)}.',
          style: AuthTextStyles.otpDescription,
        ),
        SizedBox(height: context.authScale(AppSpacing.s32)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.authScale(AppSpacing.s4)),
          child: Row(
            children: List.generate(controller.otpControllers.length * 2 - 1, (index) {
              if (index.isOdd) {
                return SizedBox(width: context.authScale(AppSpacing.s8));
              }

              final otpIndex = index ~/ 2;
              return Expanded(
                child: AuthOtpBox(
                  controller: controller.otpControllers[otpIndex],
                  focusNode: controller.otpFocusNodes[otpIndex],
                  onChanged: (value) => controller.onOtpChanged(otpIndex, value),
                ),
              );
            }),
          ),
        ),
        SizedBox(height: context.authScale(AppSpacing.s48)),
        AppActionButton(
          label: 'Verify & Continue',
          onTap: onVerify,
          backgroundColor: AuthColors.darkButton,
          borderRadius: context.authScale(AppRadius.r26),
          height: context.authScale(100),
          textStyle: context.authTextStyle(AuthTextStyles.buttonText),
        ),
        SizedBox(height: context.authScale(AppSpacing.s32)),
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              const Text(
                "Didn't receive code? ",
                style: AuthTextStyles.resendText,
                textAlign: TextAlign.center,
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Resend in 00:54',
                  style: TextStyle(
                    fontSize: 19,
                    height: 1.4,
                    color: AuthColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatPhone(String countryCode, String value) {
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length >= 7) {
      final first = digits.substring(0, 3);
      final second = digits.substring(3, 7);
      return '$countryCode ($first) $second';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.isEmpty) {
      return countryCode;
    }

    return '$countryCode $trimmedValue';
  }
}

class AuthOtpBox extends StatelessWidget {
  const AuthOtpBox({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.authScale(98),
      decoration: BoxDecoration(
        color: AuthColors.surface,
        borderRadius: BorderRadius.circular(context.authScale(AppRadius.r24)),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        style: AuthTextStyles.otpInput,
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: '',
          hintText: '.',
          hintStyle: AuthTextStyles.otpHint,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
