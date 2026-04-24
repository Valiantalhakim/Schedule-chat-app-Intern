import 'package:flutter/material.dart';

import '../../../core/constants/app_tokens.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/app_bottom_nav_bar.dart';
import 'widgets/settings_account_section.dart';
import 'widgets/settings_connections_section.dart';
import 'widgets/settings_header.dart';
import 'widgets/settings_preferences_section.dart';
import 'widgets/settings_sign_out_button.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _aiSmartAlertsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundAlt,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s12,
                  AppSpacing.s10,
                  AppSpacing.s12,
                  AppSpacing.s24,
                ),
                child: Column(
                  children: [
                    const SettingsHeader(),
                    const SizedBox(height: AppSpacing.s14),
                    const SettingsAccountSection(),
                    const SizedBox(height: AppSpacing.s12),
                    SettingsPreferencesSection(
                      notificationsEnabled: _aiSmartAlertsEnabled,
                      onNotificationsChanged: (value) {
                        setState(() {
                          _aiSmartAlertsEnabled = value;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    const SettingsConnectionsSection(),
                    const SizedBox(height: AppSpacing.s18),
                    SettingsSignOutButton(
                      onTap: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRouter.authRoute,
                          (route) => false,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.s10),
                    const Text(
                      'Version 2.4.1 - Built for intelligence',
                      style: AppTextTokens.caption,
                    ),
                  ],
                ),
              ),
            ),
            const AppBottomNavBar(
              activeItem: AppBottomNavItem.settings,
            ),
          ],
        ),
      ),
    );
  }
}
