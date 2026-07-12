import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Users management screen. Shows an empty state with the column
/// structure the live Firestore-backed data table will use once user
/// data streaming is wired up in a later phase.
class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navUsers)),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.space24),
        child: SectionCard(
          child: EmptyState(
            icon: Icons.people_outline,
            message: '${l10n.navUsers}: 0',
          ),
        ),
      ),
    );
  }
}
