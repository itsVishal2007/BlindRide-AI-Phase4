import 'dart:async';

import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/driver_assigned_args.dart';
import '../services/family_tracking_service.dart';

/// Phase 4 Family Tracking screen: a demo view of what a trusted family
/// member would see if the rider shared their ride. Refreshes its
/// "last updated" timestamp periodically so it visibly behaves like a
/// live view even without a real backend.
class FamilyTrackingScreen extends StatefulWidget {
  const FamilyTrackingScreen({super.key, this.args});

  /// Null when opened without an active ride (e.g. directly from Home
  /// or Settings) — the screen then shows [AppLocalizations.familyTrackingNoRide].
  final DriverAssignedArgs? args;

  @override
  State<FamilyTrackingScreen> createState() => _FamilyTrackingScreenState();
}

class _FamilyTrackingScreenState extends State<FamilyTrackingScreen> {
  Timer? _refreshTimer;
  DateTime _lastUpdated = DateTime.now();

  @override
  void initState() {
    super.initState();
    _refreshTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      setState(() => _lastUpdated = DateTime.now());
    });
  }

  Future<void> _copyShareLink() async {
    final args = widget.args;
    final String seed = args != null
        ? '${args.booking.pickup.name}-${args.booking.destination.name}-${args.driver.vehicleNumber}'
        : 'blindride-demo';
    final String link = FamilyTrackingService.demoShareLink(seed);
    await Clipboard.setData(ClipboardData(text: link));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.familyTrackingLinkCopied)),
    );
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final args = widget.args;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.familyTrackingTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.space16),
          children: [
            Text(
              l10n.familyTrackingSubtitle,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppDimens.space20),
            if (args == null)
              SectionCard(
                child: Text(
                  l10n.familyTrackingNoRide,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else ...[
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _row(l10n.familyTrackingRiderLocation, args.booking.pickup.displayLine),
                    _row(l10n.bookRidePickupLabel, args.booking.pickup.displayLine),
                    _row(l10n.bookRideDestinationLabel, args.booking.destination.displayLine),
                    _row(
                      l10n.familyTrackingDriverSection,
                      '${args.driver.name} • ${args.driver.vehicleType.label} • ${args.driver.vehicleNumber}',
                    ),
                    _row(l10n.familyTrackingStatus, l10n.rideStateDriverAssigned),
                    _row(
                      l10n.familyTrackingLastUpdated,
                      '${_lastUpdated.hour.toString().padLeft(2, '0')}:${_lastUpdated.minute.toString().padLeft(2, '0')}:${_lastUpdated.second.toString().padLeft(2, '0')}',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimens.space20),
              PrimaryButton(
                label: l10n.familyTrackingShareLink,
                icon: Icons.link,
                onPressed: _copyShareLink,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          Text(value, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
