import 'dart:async';

import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

/// One tick of demo driver movement, emitted by [DriverTrackingService].
class DriverTrackingUpdate {
  const DriverTrackingUpdate({
    required this.position,
    required this.etaMinutes,
    required this.arrived,
  });

  final LatLng position;
  final int etaMinutes;
  final bool arrived;
}

/// Simulates a driver's vehicle moving from one point to another on the
/// map, ticking every second with an interpolated position and a
/// shrinking ETA.
///
/// Phase 4 scope note: this is DEMO movement (linear interpolation with
/// a bit of easing) standing in for a live Firestore
/// `drivers/{id}/location` stream a later phase would subscribe to
/// instead. [track] returns a broadcast [Stream] so a screen can listen,
/// rebuild its map/ETA UI, and call [dispose] when it's done (e.g. in
/// `State.dispose()`) to cancel the underlying timer — never leaving a
/// stray timer running after the screen is gone.
class DriverTrackingService {
  Timer? _timer;
  StreamController<DriverTrackingUpdate>? _controller;

  /// Starts emitting position/ETA updates as a vehicle notionally
  /// travels from [from] to [to] over roughly [totalEtaMinutes] of
  /// simulated time, compressed into [tickInterval]-spaced ticks so a
  /// demo doesn't require the rider to actually wait several minutes.
  Stream<DriverTrackingUpdate> track({
    required LatLng from,
    required LatLng to,
    required int totalEtaMinutes,
    int totalTicks = 18,
    Duration tickInterval = const Duration(milliseconds: 900),
  }) {
    // Stop any previous run before starting a new leg (e.g. pickup ->
    // destination) on the same service instance.
    _timer?.cancel();
    _controller?.close();

    final StreamController<DriverTrackingUpdate> controller =
        StreamController<DriverTrackingUpdate>.broadcast();
    _controller = controller;

    int tick = 0;
    final int safeTotalTicks = totalTicks < 1 ? 1 : totalTicks;

    _timer = Timer.periodic(tickInterval, (timer) {
      tick++;
      final double progress = (tick / safeTotalTicks).clamp(0.0, 1.0);
      final double lat = from.latitude + (to.latitude - from.latitude) * progress;
      final double lng =
          from.longitude + (to.longitude - from.longitude) * progress;
      final int remainingMinutes =
          ((1 - progress) * totalEtaMinutes).ceil().clamp(0, totalEtaMinutes);
      final bool arrived = progress >= 1.0;

      if (!controller.isClosed) {
        controller.add(
          DriverTrackingUpdate(
            position: LatLng(lat, lng),
            etaMinutes: remainingMinutes,
            arrived: arrived,
          ),
        );
      }

      if (arrived) {
        timer.cancel();
      }
    });

    return controller.stream;
  }

  /// Cancels the running timer and closes the stream. Safe to call
  /// multiple times (e.g. once when a leg finishes, again from
  /// `dispose()`).
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _controller?.close();
    _controller = null;
  }
}
