import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Rides monitoring screen. Empty state in Phase 1; will stream live and
/// historical ride documents (status, fare, rider, driver) from
/// Firestore in a later phase.
class RidesScreen extends StatelessWidget {
  const RidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navRides)),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.space24),
        child: SectionCard(
          child: EmptyState(
            icon: Icons.route_outlined,
            message: '${l10n.navRides}: 0',
          ),
        ),
      ),
    );
  }
}
