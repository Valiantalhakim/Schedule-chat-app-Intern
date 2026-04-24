import 'package:flutter/material.dart';

import 'settings_info_row.dart';
import 'settings_section_card.dart';

class SettingsAccountSection extends StatelessWidget {
  const SettingsAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsSectionCard(
      icon: Icons.person_rounded,
      title: 'Account',
      child: Column(
        children: [
          SettingsInfoRow(
            label: 'EMAIL',
            value: 'julian.dubois@concierge.ai',
          ),
          SettingsInfoRow(
            label: 'PHONE',
            value: '+1 (555) 928-4401',
          ),
        ],
      ),
    );
  }
}
