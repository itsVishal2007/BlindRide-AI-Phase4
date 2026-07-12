import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// Driver home screen: online/offline toggle, today's earnings summary,
/// and space for the incoming ride request card (wired to a live
/// Firestore listener in a later phase).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isOnline = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimens.space16),
        children: [
          Text(
            l10n.homeGreeting('Driver'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppDimens.space24),
          SectionCard(
            child: Row(
              children: [
                Icon(
                  _isOnline ? Icons.wifi_tethering : Icons.wifi_tethering_off,
                  color: _isOnline ? AppColors.success : AppColors.textSecondary,
                ),
                const SizedBox(width: AppDimens.space12),
                Expanded(
                  child: Text(
                    _isOnline ? l10n.homeStatusOnline : l10n.homeStatusOffline,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Switch(
                  value: _isOnline,
                  onChanged: (value) => setState(() => _isOnline = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.space16),
          PrimaryButton(
            label: _isOnline ? l10n.homeGoOffline : l10n.homeGoOnline,
            icon: _isOnline ? Icons.pause_circle_outline : Icons.play_circle_outline,
            onPressed: () => setState(() => _isOnline = !_isOnline),
          ),
          const SizedBox(height: AppDimens.space24),
          SectionCard(
            title: l10n.homeTodayEarnings,
            child: Text(
              '₹0.00',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
