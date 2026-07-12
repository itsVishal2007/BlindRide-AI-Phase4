import 'package:go_router/go_router.dart';

import '../screens/login_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/users_screen.dart';
import '../screens/drivers_screen.dart';
import '../screens/rides_screen.dart';
import '../screens/settings_screen.dart';
import '../widgets/admin_shell.dart';

/// Route path constants for admin_panel.
class AppRoutes {
  AppRoutes._();

  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String users = '/users';
  static const String drivers = '/drivers';
  static const String rides = '/rides';
  static const String settings = '/settings';
}

/// Centralised router for admin_panel. The dashboard/users/drivers/
/// rides/settings routes are wrapped in [AdminShell], a persistent side
/// navigation rail suited to a desktop-width web admin console.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => AdminShell(
        currentPath: state.uri.path,
        child: child,
      ),
      routes: [
        GoRoute(
          path: AppRoutes.dashboard,
          name: 'dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.users,
          name: 'users',
          builder: (context, state) => const UsersScreen(),
        ),
        GoRoute(
          path: AppRoutes.drivers,
          name: 'drivers',
          builder: (context, state) => const DriversScreen(),
        ),
        GoRoute(
          path: AppRoutes.rides,
          name: 'rides',
          builder: (context, state) => const RidesScreen(),
        ),
        GoRoute(
          path: AppRoutes.settings,
          name: 'settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
