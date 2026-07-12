import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/fare_breakdown.dart';
import '../models/ride_booking.dart';
import '../models/vehicle_type.dart';
import '../routes/app_router.dart';
import '../services/fare_service.dart';
import '../services/tts_service.dart';
import '../widgets/vehicle_card.dart';

/// Phase 3 Vehicle Selection screen. Snapshots a DEMO distance/traffic
/// for the [RideBooking.pickup] -> [RideBooking.destination] pair once,
/// then shows every [VehicleType] with its live [FareBreakdown] so all
/// four cards are priced consistently against the same trip.
class VehicleSelectionScreen extends StatefulWidget {
  const VehicleSelectionScreen({super.key, required this.booking});

  final RideBooking booking;

  @override
  State<VehicleSelectionScreen> createState() =>
      _VehicleSelectionScreenState();
}

class _VehicleSelectionScreenState extends State<VehicleSelectionScreen> {
  late final double _distanceKm;
  late final Map<VehicleType, FareBreakdown> _fares;
  VehicleType? _selected;

  @override
  void initState() {
    super.initState();
    _distanceKm = FareService.demoDistanceKm(
      pickup: widget.booking.pickup.address,
      destination: widget.booking.destination.address,
    );
    final traffic = FareService.demoTraffic();
    _fares = FareService.calculateAllFares(
      distanceKm: _distanceKm,
      traffic: traffic,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
  }

  Future<void> _announce() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.vehicleSelectSubtitle,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  Future<void> _selectVehicle(VehicleType vehicle) async {
    setState(() => _selected = vehicle);
    final fare = _fares[vehicle]!;
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.vehicleSelectedSpoken(vehicle.label, fare.formattedTotal),
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  void _continue() {
    if (_selected == null) return;
    final fare = _fares[_selected]!;
    final booking = widget.booking.copyWith(
      vehicle: _selected,
      distanceKm: _distanceKm,
      traffic: fare.traffic,
      fare: fare,
    );
    context.push(AppRoutes.confirmRide, extra: booking);
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.vehicleSelectTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.space16,
                AppDimens.space16,
                AppDimens.space16,
                0,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.vehicleSelectRouteLabel(
                    widget.booking.pickup.name,
                    widget.booking.destination.name,
                  ),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(AppDimens.space16),
                itemCount: VehicleType.values.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppDimens.space16),
                itemBuilder: (context, index) {
                  final vehicle = VehicleType.values[index];
                  return VehicleCard(
                    vehicle: vehicle,
                    fare: _fares[vehicle]!,
                    selected: _selected == vehicle,
                    onTap: () => _selectVehicle(vehicle),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppDimens.space16),
              child: PrimaryButton(
                label: l10n.vehicleSelectContinue,
                icon: Icons.arrow_forward,
                onPressed: _selected == null ? null : _continue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
