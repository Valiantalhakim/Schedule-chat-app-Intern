import 'package:flutter/material.dart';

import '../../features/auth/presentation/auth_page.dart';
import '../../features/contacts/presentation/contact_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/schedules/presentation/add_guest/page.dart';
import '../../features/schedules/presentation/add_guest_contacts/page.dart';
import '../../features/settings/presentation/settings_page.dart';

class AppRouter {
  const AppRouter._();

  static const String rootRoute = '/';
  static const String authRoute = '/auth';
  static const String contactsRoute = '/contacts';
  static const String settingsRoute = '/settings';
  static const String homeRoute = '/home';
  static const String addGuestRoute = '/add-guest';
  static const String addGuestContactsRoute = '/add-guest/contacts';
  static const String initialRoute = rootRoute;

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    debugPrint('AppRouter.onGenerateRoute -> ${settings.name}');
    switch (settings.name) {
      case rootRoute:
      case authRoute:
        return MaterialPageRoute<void>(
          builder: (_) => const AuthPage(),
          settings: settings,
        );
      case homeRoute:
        return MaterialPageRoute<void>(
          builder: (_) => const HomePage(),
          settings: settings,
        );
      case contactsRoute:
        return MaterialPageRoute<void>(
          builder: (_) => const ContactPage(),
          settings: settings,
        );
      case settingsRoute:
        return MaterialPageRoute<void>(
          builder: (_) => const SettingsPage(),
          settings: settings,
        );
      case addGuestRoute:
        return MaterialPageRoute<void>(
          builder: (_) => const AddGuestPage(),
          settings: settings,
        );
      case addGuestContactsRoute:
        return MaterialPageRoute<void>(
          builder: (_) => const AddGuestContactsPage(),
          settings: settings,
        );
      default:
        debugPrint('AppRouter: unknown route -> ${settings.name}');
        return MaterialPageRoute<void>(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
          settings: settings,
        );
    }
  }
}
