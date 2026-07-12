import 'dart:async';

import '../models/ride_state.dart';

/// Drives the demo ride-progress timeline shown on the Live Tracking
/// screen, advancing through [RideState] values on a timer.
///
/// Phase 4 scope note: a later phase would replace this with a listener
/// on a Firestore `rides/{id}.status` field updated by the driver_app —
/// the screen consuming [start] wouldn't need to change, since it just
/// reacts to whichever [RideState] arrives next.
class RideStateService {
  Timer? _timer;
  StreamController<RideState>? _controller;

  /// The default demo progression, from a driver being found through to
  /// ride completion. Cancellation is handled separately by whichever
  /// screen calls `cancel()` on the booking flow — this service only
  /// ever moves forward.
  static const List<RideState> _defaultSequence = [
    RideState.driverAssigned,
    RideState.driverArriving,
    RideState.driverArrived,
    RideState.rideStarted,
    RideState.rideInProgress,
    RideState.nearDestination,
    RideState.rideCompleted,
  ];

  /// Emits [sequence] (defaulting to [_defaultSequence]) one state at a
  /// time, waiting [stepDuration] between each, starting immediately
  /// with the first state. The stream closes automatically once the
  /// last state is emitted.
  Stream<RideState> start({
    List<RideState> sequence = _defaultSequence,
    Duration stepDuration = const Duration(seconds: 6),
  }) {
    _timer?.cancel();
    _controller?.close();

    final StreamController<RideState> controller =
        StreamController<RideState>.broadcast();
    _controller = controller;

    int index = 0;
    void emitNext() {
      if (controller.isClosed || index >= sequence.length) {
        _timer?.cancel();
        if (!controller.isClosed) controller.close();
        return;
      }
      controller.add(sequence[index]);
      index++;
    }

    // Emit the first state right away so the UI isn't blank while
    // waiting for the first timer tick.
    emitNext();
    _timer = Timer.periodic(stepDuration, (_) => emitNext());

    return controller.stream;
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _controller?.close();
    _controller = null;
  }
}
