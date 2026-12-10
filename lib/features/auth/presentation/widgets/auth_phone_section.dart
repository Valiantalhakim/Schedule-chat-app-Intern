import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:country_flags/country_flags.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../shared/widgets/app_action_button.dart';
import '../auth_colors.dart';
import '../auth_text_styles.dart';
import '../controllers/auth_controller.dart';
import 'auth_layout.dart';

class AuthPhoneSection extends StatelessWidget {
  const AuthPhoneSection({
    super.key,
    required this.controller,
    required this.onSendOtp,
  });

  final AuthController controller;
  final VoidCallback onSendOtp;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create your account',
          style: context.authTextStyle(AuthTextStyles.title),
        ),
        SizedBox(height: context.authScale(AppSpacing.s16)),
        Text(
          "We'll send a one-time password to secure your identity.",
          style: context.authTextStyle(AuthTextStyles.subtitle),
        ),
        SizedBox(height: context.authScale(AppSpacing.s48)),
        Text(
          'PHONE NUMBER',
          style: context.authTextStyle(AuthTextStyles.sectionLabel),
        ),
        SizedBox(height: context.authScale(AppSpacing.s16)),
        Container(
          height: context.authScale(104).clamp(44.0, 104.0).toDouble(),
          decoration: BoxDecoration(
            color: AuthColors.surface,
            borderRadius: BorderRadius.circular(
              context.authScale(AppRadius.r28),
            ),
          ),
          child: Row(
            children: [
              PopupMenuButton<AuthCountryOption>(
                onSelected: controller.selectCountry,
                itemBuilder: (context) {
                  return AuthController.countryOptions.map((country) {
                    return PopupMenuItem<AuthCountryOption>(
                      value: country,
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              context.authScale(AppRadius.r6),
                            ),
                            child: CountryFlag.fromCountryCode(
                              country.flagCode,
                              theme: ImageTheme(
                                width: context.authScale(22),
                                height: context.authScale(16),
                              ),
                            ),
                          ),
                          SizedBox(width: context.authScale(AppSpacing.s10)),
                          Text('${country.label} (${country.code})'),
                        ],
                      ),
                    );
                  }).toList();
                },
                offset: Offset(0, context.authScale(70)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    context.authScale(AppRadius.r18),
                  ),
                ),
                child: Container(
                  width: context.authScale(152).clamp(74.0, 152.0).toDouble(),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: AuthColors.divider),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: context.authScale(34),
                        height: context.authScale(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(
                            context.authScale(AppRadius.r6),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x14000000),
                              blurRadius: 4,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            context.authScale(AppRadius.r6),
                          ),
                          child: CountryFlag.fromCountryCode(
                            controller.selectedCountry.flagCode,
                            theme: ImageTheme(
                              width: context.authScale(26),
                              height: context.authScale(18),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: context.authScale(AppSpacing.s10)),
                      Text(
                        controller.selectedCountry.code,
                        style: context.authTextStyle(AuthTextStyles.phoneCode),
                      ),
                      SizedBox(width: context.authScale(AppSpacing.s6)),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AuthColors.icon,
                        size: context.authScale(24),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.authScale(AppSpacing.s24),
                  ),
                  child: TextField(
                    controller: controller.phoneController,
                    focusNode: controller.phoneFocusNode,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
                    ],
                    style: context.authTextStyle(AuthTextStyles.phoneInput),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Phone number',
                      hintStyle: context
                          .authTextStyle(AuthTextStyles.sectionLabel)
                          .copyWith(color: AuthColors.hint),
                    ),
                    onChanged: controller.onPhoneChanged,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: context.authScale(AppSpacing.s40)),
        AppActionButton(
          label: 'Send OTP',
          onTap: onSendOtp,
          backgroundColor: AuthColors.accent,
          borderRadius: context.authScale(AppRadius.r26),
          height: context.authScale(97),
          shadowColor: const Color(0x33075EC8),
          textStyle: context.authTextStyle(AuthTextStyles.buttonText),
          icon: Icon(
            Icons.arrow_forward_rounded,
            color: Colors.white,
            size: context.authScale(34),
          ),
        ),
      ],
    );
  }
}
