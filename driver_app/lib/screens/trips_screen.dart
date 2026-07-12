import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Trip history tab for drivers. Empty state in Phase 1.
class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navTrips)),
      body: EmptyState(
        icon: Icons.map_outlined,
        message: l10n.tripsEmpty,
      ),
    );
  }
}
