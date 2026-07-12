import 'dart:async';

import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

import '../l10n/generated/app_localizations.dart';
import '../models/driver_assigned_args.dart';
import '../models/fare_breakdown.dart';
import '../models/place_location_x.dart';
import '../models/ride_state.dart';
import '../models/route_result.dart';
import '../models/traffic_level.dart';
import '../routes/app_router.dart';
import '../services/driver_tracking_service.dart';
import '../services/fare_service.dart';
import '../services/ride_state_service.dart';
import '../services/route_service.dart';
import '../services/tts_service.dart';
import '../widgets/ride_map_view.dart';
import '../widgets/ride_state_banner.dart';

/// Phase 4 Live Tracking screen: shows the driver moving on a map (or an
/// accessible demo fallback), the current [RideState] with voice
/// announcements, a periodically-refreshed distance/ETA/traffic/fare
/// card, and quick actions for calling, chatting, SOS, and family
/// tracking.
///
/// Reached from the Driver Assigned screen's "Track ride live" button —
/// the Phase 3 Driver Assigned screen itself is untouched so its
/// existing Call/Chat/Cancel/Manage flow keeps working exactly as
/// before.
class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key, required this.args});

  final DriverAssignedArgs args;

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final DriverTrackingService _trackingService = DriverTrackingService();
  final RideStateService _rideStateService = RideStateService();
  Timer? _trafficTimer;

  RideState _rideState = RideState.driverAssigned;
  late RouteResult _route;
  late FareBreakdown _fare;

  LatLng? _driverPosition;
  int _etaMinutes = 0;

  bool _spokeDriverClose = false;
  bool _spokeArrived = false;
  bool _spokeStarted = false;
  bool _spokeHalfway = false;
  bool _spokeNearDestination = false;
  bool _spokeCompleted = false;

  @override
  void initState() {
    super.initState();
    final booking = widget.args.booking;
    _route = RouteService.demoRoute(
      pickup: booking.pickup,
      destination: booking.destination,
    );
    _fare = booking.fare ??
        FareService.calculateFare(
          vehicle: booking.vehicle!,
          distanceKm: _route.distanceKm,
          traffic: _route.traffic,
        );
    _etaMinutes = widget.args.driver.arrivalMinutes;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startRideStateStream();
      _startTrafficRefresh();
    });
  }

  void _startRideStateStream() {
    _rideStateService.start().listen((state) {
      if (!mounted) return;
      setState(() => _rideState = state);
      _onRideStateChanged(state);
    });
  }

  Future<void> _onRideStateChanged(RideState state) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final String languageCode = Localizations.localeOf(context).languageCode;
    final booking = widget.args.booking;

    switch (state) {
      case RideState.driverAssigned:
        _startDriverLeg(
          from: _offset(booking.pickup.demoLatLng, 0.02),
          to: booking.pickup.demoLatLng,
          etaMinutes: widget.args.driver.arrivalMinutes,
        );
        break;
      case RideState.driverArriving:
        // Already animating toward pickup from the previous state; no
        // new leg needed, just let the existing stream continue.
        break;
      case RideState.driverArrived:
        if (!_spokeArrived) {
          _spokeArrived = true;
          await TtsService.instance.speak(
            l10n.voiceDriverArrived,
            languageCode: languageCode,
          );
        }
        break;
      case RideState.rideStarted:
        if (!_spokeStarted) {
          _spokeStarted = true;
          await TtsService.instance.speak(
            l10n.voiceRideStarted,
            languageCode: languageCode,
          );
        }
        _startDriverLeg(
          from: booking.pickup.demoLatLng,
          to: booking.destination.demoLatLng,
          etaMinutes: _route.durationMinutes,
        );
        break;
      case RideState.rideInProgress:
        if (!_spokeHalfway) {
          _spokeHalfway = true;
          await TtsService.instance.speak(
            l10n.voiceHalfway,
            languageCode: languageCode,
          );
        }
        break;
      case RideState.nearDestination:
        if (!_spokeNearDestination) {
          _spokeNearDestination = true;
          await TtsService.instance.speak(
            l10n.voiceNearDestination,
            languageCode: languageCode,
          );
        }
        break;
      case RideState.rideCompleted:
        _trackingService.dispose();
        _trafficTimer?.cancel();
        if (!_spokeCompleted) {
          _spokeCompleted = true;
          await TtsService.instance.speak(
            l10n.voiceRideCompleted,
            languageCode: languageCode,
          );
        }
        break;
      case RideState.driverSearching:
      case RideState.rideCancelled:
        break;
    }
  }

  LatLng _offset(LatLng point, double amount) {
    return LatLng(point.latitude + amount, point.longitude + amount);
  }

  void _startDriverLeg({
    required LatLng from,
    required LatLng to,
    required int etaMinutes,
  }) {
    _spokeDriverClose = false;
    _trackingService
        .track(from: from, to: to, totalEtaMinutes: etaMinutes)
        .listen((update) {
      if (!mounted) return;
      setState(() {
        _driverPosition = update.position;
        _etaMinutes = update.etaMinutes;
      });
      _maybeAnnounceDriverClose(update.etaMinutes);
    });
  }

  Future<void> _maybeAnnounceDriverClose(int etaMinutes) async {
    if (_spokeDriverClose) return;
    if (etaMinutes > 3) return;
    if (_rideState != RideState.driverAssigned &&
        _rideState != RideState.driverArriving) {
      return;
    }
    _spokeDriverClose = true;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.voiceDriverClose,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  void _startTrafficRefresh() {
    _trafficTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (!mounted || _rideState.isTerminal) return;
      const List<TrafficLevel> cycle = [
        TrafficLevel.low,
        TrafficLevel.medium,
        TrafficLevel.high,
      ];
      final TrafficLevel next =
          cycle[(cycle.indexOf(_route.traffic) + 1) % cycle.length];
      setState(() {
        _route = RouteService.demoRoute(
          pickup: widget.args.booking.pickup,
          destination: widget.args.booking.destination,
          trafficOverride: next,
        );
        _fare = FareService.recalculateForTraffic(
          previous: _fare,
          traffic: next,
        );
      });
    });
  }

  String _rideStateLabel(AppLocalizations l10n, RideState state) {
    switch (state) {
      case RideState.driverSearching:
        return l10n.rideStateDriverSearching;
      case RideState.driverAssigned:
        return l10n.rideStateDriverAssigned;
      case RideState.driverArriving:
        return l10n.rideStateDriverArriving;
      case RideState.driverArrived:
        return l10n.rideStateDriverArrived;
      case RideState.rideStarted:
        return l10n.rideStateRideStarted;
      case RideState.rideInProgress:
        return l10n.rideStateRideInProgress;
      case RideState.nearDestination:
        return l10n.rideStateNearDestination;
      case RideState.rideCompleted:
        return l10n.rideStateRideCompleted;
      case RideState.rideCancelled:
        return l10n.rideStateRideCancelled;
    }
  }

  void _showDemoNotice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _openChat() {
    context.push(AppRoutes.chatDriver, extra: widget.args.driver);
  }

  void _openSos() {
    context.push(AppRoutes.emergencySos, extra: widget.args);
  }

  void _openFamilyTracking() {
    context.push(AppRoutes.familyTracking, extra: widget.args);
  }

  @override
  void dispose() {
    _trackingService.dispose();
    _rideStateService.dispose();
    _trafficTimer?.cancel();
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final booking = widget.args.booking;
    final driver = widget.args.driver;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.liveTrackingTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.space16),
          children: [
            RideMapView(
              pickup: booking.pickup.demoLatLng,
              destination: booking.destination.demoLatLng,
              driverPosition: _driverPosition,
              polyline: _route.polyline,
            ),
            const SizedBox(height: AppDimens.space16),
            RideStateBanner(
              state: _rideState,
              label: _rideStateLabel(l10n, _rideState),
            ),
            const SizedBox(height: AppDimens.space16),
            if (_rideState == RideState.rideCompleted)
              _completedCard(l10n)
            else ...[
              SectionCard(
                title: '${driver.name} • ${driver.vehicleType.label}',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(driver.vehicleNumber),
                    const SizedBox(height: AppDimens.space8),
                    Text(l10n.liveTrackingDriverEtaMinutes(_etaMinutes)),
                  ],
                ),
              ),
              const SizedBox(height: AppDimens.space16),
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow(l10n.liveTrackingDistance, _route.formattedDistance),
                    _infoRow(l10n.liveTrackingEta, _route.formattedDuration),
                    _infoRow(l10n.liveTrackingTraffic, _route.traffic.label),
                    _infoRow(
                      l10n.liveTrackingSurcharge,
                      _fare.formattedTrafficCharge,
                    ),
                    _infoRow(
                      l10n.liveTrackingUpdatedFare,
                      _fare.formattedTotal,
                      emphasize: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimens.space16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.call),
                      label: Text(l10n.liveTrackingCall),
                      onPressed: () =>
                          _showDemoNotice(l10n.driverAssignedCallDemoNotice),
                    ),
                  ),
                  const SizedBox(width: AppDimens.space12),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.chat_bubble_outline),
                      label: Text(l10n.liveTrackingChat),
                      onPressed: _openChat,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.space12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.people_outline),
                      label: Text(l10n.liveTrackingFamilyTracking),
                      onPressed: _openFamilyTracking,
                    ),
                  ),
                  const SizedBox(width: AppDimens.space12),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon:
                          const Icon(Icons.emergency_share, color: AppColors.error),
                      label: Text(
                        l10n.liveTrackingSos,
                        style: const TextStyle(color: AppColors.error),
                      ),
                      onPressed: _openSos,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _completedCard(AppLocalizations l10n) {
    return SectionCard(
      child: Column(
        children: [
          const Icon(Icons.flag_circle, color: AppColors.success, size: 48),
          const SizedBox(height: AppDimens.space12),
          Text(
            l10n.liveTrackingCompletedTitle,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimens.space8),
          Text(
            l10n.liveTrackingCompletedBody,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppDimens.space20),
          PrimaryButton(
            label: l10n.liveTrackingBackHome,
            icon: Icons.home,
            onPressed: () => context.go(AppRoutes.home),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value, {bool emphasize = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.space4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: emphasize
                ? Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700)
                : Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
