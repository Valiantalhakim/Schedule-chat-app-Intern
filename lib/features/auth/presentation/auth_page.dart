import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/routing/app_router.dart';
import 'controllers/auth_controller.dart';
import 'widgets/auth_concierge_tip_card.dart';
import 'widgets/auth_footer_text.dart';
import 'widgets/auth_layout.dart';
import 'widgets/auth_otp_section.dart';
import 'widgets/auth_phone_section.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late final AuthController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AuthController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _sendOtp() {
    FocusScope.of(context).unfocus();
    final validationMessage = _controller.validatePhone();
    if (validationMessage != null) {
      _showMessage(validationMessage);
      _controller.focusPhone();
      return;
    }

    _showMessage(
      'OTP send to ${_controller.selectedCountry.code} ${_controller.phoneNumber.trim()}.',
    );
    _controller.focusFirstOtp();
  }

  void _verifyOtp() {
    FocusScope.of(context).unfocus();
    final validationMessage = _controller.validateOtp();
    if (validationMessage != null) {
      _showMessage(validationMessage);
      return;
    }

    Navigator.of(context).pushReplacementNamed(AppRouter.homeRoute);
  }

  void _changePhone() {
    _controller.focusPhone();
    _showMessage('Please change your phone number.');
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: AuthLayout(
              child: Builder(
                builder: (context) => SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.authScale(AppSpacing.s24),
                    vertical: context.authScale(AppSpacing.s16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AuthPhoneSection(
                        controller: _controller,
                        onSendOtp: _sendOtp,
                      ),
                      SizedBox(height: context.authScale(AppSpacing.s80)),
                      const Divider(
                        color: Color(0xFFE5E7EF),
                        thickness: 1,
                        height: 1,
                      ),
                      SizedBox(height: context.authScale(AppSpacing.s64)),
                      AuthOtpSection(
                        controller: _controller,
                        onChangePhone: _changePhone,
                        onVerify: _verifyOtp,
                      ),
                      SizedBox(height: context.authScale(AppSpacing.s48)),
                      const AuthConciergeTipCard(),
                      SizedBox(height: context.authScale(AppSpacing.s128)),
                      const AuthFooterText(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
