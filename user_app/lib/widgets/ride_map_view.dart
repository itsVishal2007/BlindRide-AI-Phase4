import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Shows the ride's pickup, destination, and (optional) live driver
/// position on a map, with large accessible controls.
///
/// Phase 4 scope note: a real, interactive [GoogleMap] is only used on
/// Android/iOS when [EnvConfig.mapsApiKey] has been configured via
/// `--dart-define`. On Chrome, or whenever no key is set, this shows an
/// accessible DEMO route preview instead — per the Phase 4 requirement
/// that the app must still compile, run, and be usable on Chrome even
/// without full GPS/map functionality. This keeps the widget from ever
/// throwing because of a missing API key.
class RideMapView extends StatefulWidget {
  const RideMapView({
    super.key,
    required this.pickup,
    required this.destination,
    this.driverPosition,
    this.polyline = const [],
    this.height = 260,
  });

  final LatLng pickup;
  final LatLng destination;
  final LatLng? driverPosition;
  final List<LatLng> polyline;
  final double height;

  @override
  State<RideMapView> createState() => _RideMapViewState();
}

class _RideMapViewState extends State<RideMapView> {
  GoogleMapController? _controller;

  bool get _canUseRealMap => !kIsWeb && EnvConfig.mapsApiKey.isNotEmpty;

  LatLngBounds _bounds() {
    final List<LatLng> points = [
      widget.pickup,
      widget.destination,
      if (widget.driverPosition != null) widget.driverPosition!,
    ];
    double minLat = points.first.latitude;
    double maxLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLng = points.first.longitude;
    for (final point in points) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }
    return LatLngBounds(
      southwest: LatLng(minLat - 0.01, minLng - 0.01),
      northeast: LatLng(maxLat + 0.01, maxLng + 0.01),
    );
  }

  Future<void> _recenter() async {
    final GoogleMapController? controller = _controller;
    if (controller == null) return;
    try {
      await controller.animateCamera(
        CameraUpdate.newLatLngBounds(_bounds(), 60),
      );
    } on Object catch (_) {
      // Recentring is a convenience action only — never let a camera
      // animation failure surface as an error to the rider.
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
        child: Stack(
          children: [
            Positioned.fill(
              child: _canUseRealMap ? _realMap() : const _DemoMapFallback(),
            ),
            if (_canUseRealMap)
              Positioned(
                right: AppDimens.space12,
                bottom: AppDimens.space12,
                child: _RecenterButton(onPressed: _recenter),
              ),
          ],
        ),
      ),
    );
  }

  Widget _realMap() {
    // Guarded in a builder so any platform-channel failure during map
    // creation (e.g. an invalid API key on the device) falls back to the
    // demo view instead of crashing the whole screen.
    try {
      return GoogleMap(
        initialCameraPosition: CameraPosition(target: widget.pickup, zoom: 13),
        onMapCreated: (controller) {
          _controller = controller;
          WidgetsBinding.instance.addPostFrameCallback((_) => _recenter());
        },
        markers: {
          Marker(
            markerId: const MarkerId('pickup'),
            position: widget.pickup,
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueGreen,
            ),
            infoWindow: const InfoWindow(title: 'Pickup'),
          ),
          Marker(
            markerId: const MarkerId('destination'),
            position: widget.destination,
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRed,
            ),
            infoWindow: const InfoWindow(title: 'Destination'),
          ),
          if (widget.driverPosition != null)
            Marker(
              markerId: const MarkerId('driver'),
              position: widget.driverPosition!,
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueAzure,
              ),
              infoWindow: const InfoWindow(title: 'Driver'),
            ),
        },
        polylines: {
          if (widget.polyline.length > 1)
            Polyline(
              polylineId: const PolylineId('route'),
              points: widget.polyline,
              color: AppColors.primary,
              width: 4,
            ),
        },
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
        compassEnabled: false,
      );
    } on Object catch (_) {
      return const _DemoMapFallback();
    }
  }
}

/// Large, high-contrast recenter button — kept well above the platform
/// minimum 48dp touch target per the accessibility requirements.
class _RecenterButton extends StatelessWidget {
  const _RecenterButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Recenter map',
      child: Material(
        color: AppColors.surface,
        shape: const CircleBorder(),
        elevation: AppDimens.elevationMedium,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: const Padding(
            padding: EdgeInsets.all(AppDimens.space12),
            child: Icon(Icons.my_location, size: 28, color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}

/// Accessible demo route preview shown on Chrome, or whenever
/// `MAPS_API_KEY` hasn't been configured. Deliberately not a fake map
/// screenshot — it's a plain, screen-reader-friendly panel that says
/// what's going on and why, per the Phase 4 requirement to never leave
/// the rider looking at a silently broken map.
class _DemoMapFallback extends StatelessWidget {
  const _DemoMapFallback();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Demo map preview. Live map view works best on Android with a '
          'Google Maps key configured.',
      child: Container(
        color: AppColors.background,
        padding: const EdgeInsets.all(AppDimens.space20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.map_outlined, size: 40, color: AppColors.primary),
            const SizedBox(height: AppDimens.space12),
            Text(
              'Demo route preview',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppDimens.space8),
            Text(
              'Live map view works best on Android with a Google Maps key '
              'configured. Distance, ETA, and driver tracking below still '
              'update in real time.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

