import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Ride history tab. Shows an empty state in Phase 1; will stream ride
/// documents from the `rides` Firestore collection in a later phase.
class RidesScreen extends StatelessWidget {
  const RidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeRecentRides)),
      body: EmptyState(
        icon: Icons.local_taxi_outlined,
        message: l10n.homeNoRecentRides,
      ),
    );
  }
}
