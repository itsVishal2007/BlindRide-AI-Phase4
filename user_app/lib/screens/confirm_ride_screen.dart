import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/ride_booking.dart';
import '../models/vehicle_type.dart';
import '../routes/app_router.dart';
import '../services/tts_service.dart';
import '../widgets/fare_breakdown_list.dart';

/// Phase 3 Confirm Ride screen: shows the full trip summary and speaks
/// "You selected {vehicle}. Estimated fare is {fare}. Press Confirm
/// Ride." before the rider taps the large Confirm Ride button.
class ConfirmRideScreen extends StatefulWidget {
  const ConfirmRideScreen({super.key, required this.booking});

  final RideBooking booking;

  @override
  State<ConfirmRideScreen> createState() => _ConfirmRideScreenState();
}

class _ConfirmRideScreenState extends State<ConfirmRideScreen> {
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
  }

  Future<void> _announce() async {
    final l10n = AppLocalizations.of(context)!;
    final vehicle = widget.booking.vehicle!;
    final fare = widget.booking.fare!;
    await TtsService.instance.speak(
      l10n.confirmRideSpoken(vehicle.label, fare.formattedTotal),
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  Future<void> _confirm() async {
    setState(() => _confirming = true);
    if (!mounted) return;
    context.pushReplacement(
      AppRoutes.searchDriver,
      extra: widget.booking,
    );
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final booking = widget.booking;
    final VehicleType vehicle = booking.vehicle!;
    final fare = booking.fare!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.confirmRideTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.space16),
          children: [
            SectionCard(
              title: l10n.confirmRideTripSection,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _tripRow(
                    context,
                    Icons.my_location,
                    l10n.bookRidePickupLabel,
                    booking.pickup.displayLine,
                  ),
                  const SizedBox(height: AppDimens.space12),
                  _tripRow(
                    context,
                    Icons.flag,
                    l10n.bookRideDestinationLabel,
                    booking.destination.displayLine,
                  ),
                  const SizedBox(height: AppDimens.space12),
                  _tripRow(
                    context,
                    vehicle.icon,
                    l10n.confirmRideVehicleLabel,
                    vehicle.label,
                  ),
                  const SizedBox(height: AppDimens.space12),
                  _tripRow(
                    context,
                    Icons.schedule,
                    l10n.confirmRideEtaLabel,
                    l10n.confirmRideEtaValue(vehicle.demoEtaMinutes),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.space16),
            SectionCard(
              title: l10n.confirmRideFareSection,
              child: FareBreakdownList(fare: fare),
            ),
            const SizedBox(height: AppDimens.space32),
            PrimaryButton(
              label: l10n.confirmRideButton,
              icon: Icons.check_circle_outline,
              isLoading: _confirming,
              onPressed: _confirm,
            ),
          ],
        ),
      ),
    );
  }

  Widget _tripRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Semantics(
      label: '$label: $value',
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: AppDimens.iconMedium),
          const SizedBox(width: AppDimens.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
