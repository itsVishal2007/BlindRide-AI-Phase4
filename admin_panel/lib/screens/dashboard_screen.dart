import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Dashboard overview screen: four metric cards laid out responsively.
/// Values show a real zero-state count in Phase 1; live counts are
/// streamed from Firestore in a later phase.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.dashboardTitle)),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.space24),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 900
                ? 4
                : constraints.maxWidth >= 600
                    ? 2
                    : 1;

            final metrics = [
              (l10n.dashboardTotalUsers, '0', Icons.people, AppColors.roleUser),
              (l10n.dashboardTotalDrivers, '0', Icons.local_taxi, AppColors.roleDriver),
              (l10n.dashboardActiveRides, '0', Icons.route, AppColors.info),
              (l10n.dashboardCompletedToday, '0', Icons.check_circle, AppColors.success),
            ];

            return GridView.count(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: AppDimens.space16,
              crossAxisSpacing: AppDimens.space16,
              childAspectRatio: 2.2,
              children: [
                for (final metric in metrics)
                  SectionCard(
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: metric.$4.withValues(alpha: 0.12),
                          child: Icon(metric.$3, color: metric.$4),
                        ),
                        const SizedBox(width: AppDimens.space16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              metric.$2,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            Text(
                              metric.$1,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
