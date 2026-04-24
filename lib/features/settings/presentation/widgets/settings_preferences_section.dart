import 'package:flutter/material.dart';

import '../../../../core/constants/app_tokens.dart';
import 'settings_info_row.dart';
import 'settings_section_card.dart';

class SettingsPreferencesSection extends StatelessWidget {
  const SettingsPreferencesSection({
    super.key,
    required this.notificationsEnabled,
    required this.onNotificationsChanged,
  });

  final bool notificationsEnabled;
  final ValueChanged<bool> onNotificationsChanged;

  @override
  Widget build(BuildContext context) {
    return SettingsSectionCard(
      icon: Icons.tune_rounded,
      title: 'Preferences',
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: SettingsInfoRow(
                  label: 'NOTIFICATIONS',
                  value: 'AI Smart Alerts',
                  trailing: SizedBox.shrink(),
                ),
              ),
              Transform.scale(
                scale: 0.84,
                child: Switch(
                  value: notificationsEnabled,
                  onChanged: onNotificationsChanged,
                  activeThumbColor: Colors.white,
                  activeTrackColor: AppColors.accent,
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: AppColors.border,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          const SettingsInfoRow(
            label: 'VISUAL THEME',
            value: 'System Adaptive',
            trailing: Icon(
              Icons.brightness_4_outlined,
              size: 16,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
