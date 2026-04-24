import 'package:flutter/material.dart';

import '../../core/constants/app_radius.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/routing/app_router.dart';

enum AppBottomNavItem {
  schedules,
  chats,
  settings,
}

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.activeItem,
  });

  final AppBottomNavItem activeItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        AppSpacing.s12,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE7EAF2)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.calendar_today_outlined,
            label: 'SCHEDULES',
            isActive: activeItem == AppBottomNavItem.schedules,
            onTap: () => _handleTap(context, AppBottomNavItem.schedules),
          ),
          _NavItem(
            icon: Icons.chat_bubble_rounded,
            label: 'CHATS',
            isActive: activeItem == AppBottomNavItem.chats,
            onTap: () => _handleTap(context, AppBottomNavItem.chats),
          ),
          _NavItem(
            icon: Icons.settings_outlined,
            label: 'SETTINGS',
            isActive: activeItem == AppBottomNavItem.settings,
            onTap: () => _handleTap(context, AppBottomNavItem.settings),
          ),
        ],
      ),
    );
  }

  void _handleTap(BuildContext context, AppBottomNavItem item) {
    if (item == activeItem) {
      return;
    }

    final String routeName = switch (item) {
      AppBottomNavItem.schedules => AppRouter.homeRoute,
      AppBottomNavItem.chats => AppRouter.contactsRoute,
      AppBottomNavItem.settings => AppRouter.settingsRoute,
    };

    Navigator.of(context).pushReplacementNamed(routeName);
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color color =
        isActive ? const Color(0xFF1D71E8) : const Color(0xFFC2C7D3);

    final Widget iconWidget = isActive
        ? Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s18,
              vertical: AppSpacing.s10,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF1D71E8),
              borderRadius: BorderRadius.circular(AppRadius.r12),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 18,
            ),
          )
        : Icon(
            icon,
            size: 18,
            color: color,
          );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.r12),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s8,
          vertical: AppSpacing.s4,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconWidget,
            const SizedBox(height: AppSpacing.s6),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
