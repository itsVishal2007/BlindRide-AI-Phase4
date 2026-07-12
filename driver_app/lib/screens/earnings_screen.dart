import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Earnings tab for drivers. Empty state in Phase 1; a weekly/monthly
/// earnings chart is added once ride-completion data exists.
class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navEarnings)),
      body: EmptyState(
        icon: Icons.payments_outlined,
        message: l10n.earningsEmpty,
      ),
    );
  }
}
