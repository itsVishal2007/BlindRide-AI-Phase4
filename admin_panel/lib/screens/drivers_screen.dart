import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Drivers management screen. Empty state in Phase 1; will list driver
/// documents (name, vehicle, status, rating) from Firestore in a later
/// phase.
class DriversScreen extends StatelessWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navDrivers)),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.space24),
        child: SectionCard(
          child: EmptyState(
            icon: Icons.local_taxi_outlined,
            message: '${l10n.navDrivers}: 0',
          ),
        ),
      ),
    );
  }
}
