import 'package:flutter/material.dart';

import '../auth_colors.dart';
import 'auth_layout.dart';

class AuthFooterText extends StatelessWidget {
  const AuthFooterText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.authScale(128)),
      child: Center(
        child: Text.rich(
          TextSpan(
            style: TextStyle(
              fontSize: context.authScale(17),
              height: 1.55,
              color: AuthColors.footerText,
            ),
            children: [
              const TextSpan(text: 'By continuing, you agree to Concierge\'s '),
              TextSpan(
                text: 'Terms of\nService',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AuthColors.footerLink,
                ),
              ),
              const TextSpan(text: ' and '),
              TextSpan(
                text: 'Privacy Policy.',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AuthColors.footerLink,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
