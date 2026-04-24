import 'package:flutter/material.dart';

import '../auth_colors.dart';
import 'auth_layout.dart';

class AuthConciergeTipCard extends StatelessWidget {
  const AuthConciergeTipCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.authScale(24),
        vertical: context.authScale(24),
      ),
      decoration: BoxDecoration(
        color: AuthColors.tipSurface,
        borderRadius: BorderRadius.circular(context.authScale(28)),
        border: Border.all(
          color: AuthColors.tipBorder,
          width: context.authScale(1.8),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TipIcon(),
          SizedBox(width: context.authScale(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Concierge Tip',
                  style: TextStyle(
                    fontSize: context.authScale(20),
                    fontWeight: FontWeight.w700,
                    color: AuthColors.title,
                  ),
                ),
                SizedBox(height: context.authScale(8)),
                Text(
                  'Enable "Smart Sync" on the next screen\n'
                  'to let AI automatically organize your\n'
                  'existing calendar events.',
                  style: TextStyle(
                    fontSize: context.authScale(18),
                    height: 1.6,
                    color: AuthColors.tipText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TipIcon extends StatelessWidget {
  const _TipIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.authScale(68),
      height: context.authScale(68),
      decoration: BoxDecoration(
        color: AuthColors.tipIconSurface,
        borderRadius: BorderRadius.circular(context.authScale(18)),
      ),
      child: Icon(
        Icons.lightbulb_rounded,
        color: AuthColors.tipIcon,
        size: context.authScale(34),
      ),
    );
  }
}
