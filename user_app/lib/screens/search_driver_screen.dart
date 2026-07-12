import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/driver.dart';
import '../models/driver_assigned_args.dart';
import '../models/ride_booking.dart';
import '../routes/app_router.dart';
import '../services/driver_matching_service.dart';
import '../services/tts_service.dart';

/// Phase 3 Search Driver screen: a pulsing radar-style animation plays
/// while [DriverMatchingService] looks for a nearby driver, then the app
/// automatically continues to the Driver Assigned screen.
class SearchDriverScreen extends StatefulWidget {
  const SearchDriverScreen({super.key, required this.booking});

  final RideBooking booking;

  @override
  State<SearchDriverScreen> createState() => _SearchDriverScreenState();
}

class _SearchDriverScreenState extends State<SearchDriverScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startSearch());
  }

  Future<void> _startSearch() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.searchDriverSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    final Driver driver =
        await DriverMatchingService.findNearbyDriver(widget.booking.vehicle!);
    if (!mounted) return;
    context.pushReplacement(
      AppRoutes.driverAssigned,
      extra: DriverAssignedArgs(booking: widget.booking, driver: driver),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.searchDriverTitle),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.space24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 220,
                  height: 220,
                  child: AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          for (final delay in [0.0, 0.33, 0.66])
                            _pulseRing(delay),
                          Container(
                            width: 88,
                            height: 88,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primary,
                            ),
                            child: const Icon(
                              Icons.local_taxi,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppDimens.space32),
                Semantics(
                  liveRegion: true,
                  label: l10n.searchDriverSpoken,
                  child: Text(
                    l10n.searchDriverSpoken,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: AppDimens.space12),
                Text(
                  l10n.searchDriverWaitHint,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _pulseRing(double delayFraction) {
    final double t = (_pulseController.value + delayFraction) % 1.0;
    final double size = 88 + (132 * t);
    final double opacity = (1 - t).clamp(0.0, 1.0);
    return Opacity(
      opacity: opacity,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}
