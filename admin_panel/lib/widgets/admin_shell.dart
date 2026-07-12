import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../routes/app_router.dart';

/// Persistent side-navigation shell for the web admin console. Uses
/// [NavigationRail] with extended labels, appropriate for the desktop
/// browser widths admin_panel is designed for.
class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.child, required this.currentPath});

  final Widget child;
  final String currentPath;

  int _indexForPath(String path) {
    if (path.startsWith(AppRoutes.users)) return 1;
    if (path.startsWith(AppRoutes.drivers)) return 2;
    if (path.startsWith(AppRoutes.rides)) return 3;
    if (path.startsWith(AppRoutes.settings)) return 4;
    return 0;
  }

  void _onDestinationSelected(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRoutes.dashboard);
        break;
      case 1:
        context.go(AppRoutes.users);
        break;
      case 2:
        context.go(AppRoutes.drivers);
        break;
      case 3:
        context.go(AppRoutes.rides);
        break;
      case 4:
        context.go(AppRoutes.settings);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentIndex = _indexForPath(currentPath);

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: currentIndex,
            onDestinationSelected: (index) => _onDestinationSelected(context, index),
            extended: MediaQuery.of(context).size.width >= 900,
            backgroundColor: AppColors.surface,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppDimens.space16),
              child: Column(
                children: [
                  const Icon(Icons.admin_panel_settings, size: 32, color: AppColors.roleAdmin),
                  const SizedBox(height: AppDimens.space8),
                  Text(l10n.appTitle, style: Theme.of(context).textTheme.titleSmall),
                ],
              ),
            ),
            destinations: [
              NavigationRailDestination(
                icon: const Icon(Icons.dashboard_outlined),
                selectedIcon: const Icon(Icons.dashboard),
                label: Text(l10n.navDashboard),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.people_outline),
                selectedIcon: const Icon(Icons.people),
                label: Text(l10n.navUsers),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.local_taxi_outlined),
                selectedIcon: const Icon(Icons.local_taxi),
                label: Text(l10n.navDrivers),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.route_outlined),
                selectedIcon: const Icon(Icons.route),
                label: Text(l10n.navRides),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings),
                label: Text(l10n.navSettings),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: SafeArea(child: child)),
        ],
      ),
    );
  }
}
