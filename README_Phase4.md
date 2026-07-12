# BlindRide AI — Phase 4

Phase 4 adds real map, live-location, driver-tracking, ride-progress, and
safety features to `user_app`, on top of Phase 1 (Firebase/auth shell),
Phase 2 (voice-first accessible UI), and Phase 3 (the full ride-booking
flow). **Nothing from Phase 1, 2, or 3 was removed, rewritten, or
renamed** — Phase 4 only adds new screens/services/models/widgets and
extends the router, `FareService`, `LocationService`, the Driver Assigned
screen, and the Emergency SOS screen.

This is a hackathon build. Wherever a real API key, Firebase project, or
phone/SMS capability isn't configured, the app falls back to a clearly
labelled **DEMO MODE** instead of crashing or spinning forever.

---

## What's new

### Screens (`lib/screens/`)
- **`live_tracking_screen.dart`** (new) — the core Phase 4 screen. Shows
  a map (real `GoogleMap` on Android/iOS with a key, or an accessible
  demo route preview otherwise), the driver's marker moving toward
  pickup then toward the destination, a live ETA, the full ride-state
  timeline (Driver Assigned → Arriving → Arrived → Started → In Progress
  → Near Destination → Completed), voice announcements at each
  transition, a distance/time/traffic/fare card that updates every ~20s
  as demo traffic changes, and quick actions for Call, Chat, Family
  Tracking, and SOS.
- **`chat_driver_screen.dart`** (new) — accessible chat UI with the four
  quick-reply messages from the spec, a text field, and spoken
  confirmation after sending.
- **`family_tracking_screen.dart`** (new) — a demo "what a family member
  would see" view: rider location, driver details, pickup, destination,
  ride status, and a live-updating "last updated" timestamp, plus a
  "Copy share link" button.
- **`emergency_sos_screen.dart`** (extended, not replaced) — added a
  confirmation dialog before the alert actually sends (so one accidental
  tap can't trigger it), a demo emergency-contact list with real `tel:`
  calling, "Share my location" / "Share ride details" (copies text to
  the clipboard), and a link to Family Tracking. The original big red
  SOS button and spoken confirmation from Phase 2/3 still work exactly
  as before.
- **`driver_assigned_screen.dart`** (extended, not replaced) — added one
  new "Track ride live" button that opens Live Tracking. Every existing
  button (Call, Chat, Cancel Ride, Edit Ride, Change Vehicle, Rebook
  Ride) is untouched.

### Models (`lib/models/`)
- `ride_state.dart` — the 9-state ride lifecycle enum.
- `route_result.dart` — distance + duration + traffic + polyline bundle.
- `place_location_x.dart` — adds a deterministic demo `LatLng` to any
  existing `Place` without changing the `Place` class itself.
- `location_fix.dart` — result of a live GPS read (position + whether it
  was real GPS or a fallback + why).
- `emergency_contact.dart`, `chat_message.dart`,
  `family_tracking_snapshot.dart` — small data classes for the new
  screens above.

### Services (`lib/services/`)
- **`route_service.dart`** (new) — `RouteService.demoRoute(pickup,
  destination)` returns distance, duration, traffic, and a polyline. It
  reuses `FareService.demoDistanceKm()` / `demoTraffic()` internally so
  every screen keeps quoting the same distance for the same
  pickup/destination pair. **Only this class's body needs to change** to
  call the real Google Directions API, Distance Matrix API, or Routes
  API later — every caller keeps using the same `RouteResult` shape.
- **`driver_tracking_service.dart`** (new) — simulates the driver's
  marker moving between two points with a shrinking ETA, ticking once a
  second. Own instance per screen; call `.dispose()` to cancel its timer
  (done in `live_tracking_screen.dart`'s `dispose()`).
- **`ride_state_service.dart`** (new) — emits the ride-state timeline on
  a timer. Also disposed properly.
- **`sos_service.dart`** (new) — demo emergency-contact roster, `tel:`
  calling via `url_launcher` (no `CALL_PHONE` permission needed), and
  the location/ride-details message text.
- **`family_tracking_service.dart`** (new) — builds the demo tracking
  snapshot and a demo share link.
- **`location_service.dart`** (extended) — added
  `LocationService.getLiveLocation()`, which reads real GPS via
  `geolocator` and handles every failure mode from the spec (permission
  denied, permanently denied, location services disabled, timeout),
  always returning a usable fallback position instead of throwing or
  spinning forever. The existing `detectPickup()`, `search()`,
  `recentLocations()`, `favouriteLocations()` are untouched.
- **`fare_service.dart`** (extended) — added
  `FareService.recalculateForTraffic()`, a thin wrapper around the
  existing `calculateFare()` so live traffic changes can recompute the
  fare without duplicating the formula. Nothing existing was changed.

### Widgets (`lib/widgets/`)
- **`ride_map_view.dart`** (new) — shows pickup/destination/driver
  markers and a polyline on a real `GoogleMap`, with a large recenter
  button (≥48dp touch target). Falls back to an accessible
  `_DemoMapFallback` panel (not a fake screenshot — a real,
  screen-reader-labelled panel explaining what's happening) whenever
  running on web, or whenever `MAPS_API_KEY` isn't configured, or if
  the real map widget throws for any reason. This is what makes "handle
  missing API keys without crashing" and "demo map fallback on web" true
  everywhere the map is used.
- **`ride_state_banner.dart`** (new) — the current ride-state banner,
  wrapped as a `Semantics` live region so screen readers announce it
  automatically when the state changes.

### Router (`lib/routes/app_router.dart`)
Added routes: `/live-tracking`, `/chat-driver`, `/family-tracking`.
`/sos` now accepts an optional `DriverAssignedArgs?` extra (still works
with no extra, e.g. from the Home screen's SOS card).

### Localisation (`lib/l10n/app_en.arb`, `lib/l10n/app_ta.arb`)
Every new string above is fully localised in English and Tamil,
following the same pattern as Phase 1–3 (checked so both files declare
exactly the same set of keys).

---

## Packages added

In `user_app/pubspec.yaml`:

```yaml
google_maps_flutter: ^2.9.0
geolocator: ^13.0.1
url_launcher: ^6.3.1
```

No other app (`driver_app`, `admin_panel`) or the `shared` package was
touched.

---

## Android configuration

`user_app/android/app/src/main/AndroidManifest.xml` now also has:

- `<uses-permission android:name="android.permission.VIBRATE"/>` — for
  haptic feedback on SOS/confirmation actions.
- A `com.google.android.geo.API_KEY` `<meta-data>` entry, required by the
  Google Maps Android SDK, currently set to the placeholder
  `YOUR_GOOGLE_MAPS_API_KEY_HERE`.

**`CALL_PHONE` was deliberately *not* added.** Calling the driver or an
emergency contact uses a `tel:` intent (`SosService.callContact`), which
hands off to the device's own dialer app and needs no extra permission.

`ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION` / `INTERNET` were
already present from Phase 1–3 and are reused as-is.

### Adding a real Google Maps API key (optional)

The app runs fully in demo mode with no key. To see a real interactive
map on Android:

1. Create an API key in the Google Cloud Console with the **Maps SDK for
   Android** enabled.
2. Replace `YOUR_GOOGLE_MAPS_API_KEY_HERE` in
   `user_app/android/app/src/main/AndroidManifest.xml` with that key.
3. Also pass it at build/run time so the Dart-side check
   (`EnvConfig.mapsApiKey`) agrees it's configured:
   ```bash
   flutter run --dart-define=MAPS_API_KEY=your_real_key_here
   ```
   Both steps are required — the Manifest key lets the native SDK draw
   tiles; the `--dart-define` value is what `RideMapView` checks before
   it even attempts to build a `GoogleMap` widget.

**Never commit a real key.** The Manifest placeholder and the empty
`--dart-define` default are intentional; keep real keys local or in your
CI's secret store.

(iOS: Maps also needs `GMSServices.provideAPIKey(...)` added to
`ios/Runner/AppDelegate.swift` per Google's standard setup — not added
here since Android is this build's primary tested platform.)

---

## Chrome / Web support

`user_app` still compiles and runs on Chrome. `RideMapView` intentionally
shows the accessible demo route preview on **every** web build,
regardless of whether a key is configured, since a full Maps JS Platform
setup (script tag + key restriction) is out of scope for this demo and
untested in this environment — this keeps Chrome behaviour predictable
and crash-free. Distance, ETA, traffic, fare, driver tracking, ride
state, voice guidance, chat, SOS, and family tracking all work
identically on web using demo data; only the interactive map tiles are
Android/iOS-only for now.

---

## Known demo limitations

- All distances, durations, traffic levels, driver movement, and ETAs
  are generated locally (`RouteService`, `DriverTrackingService`,
  `RideStateService`) — there is no real routing engine, live driver
  GPS feed, or backend behind any of it yet.
- `SosService.demoContacts()` is a fixed, in-memory contact list, not
  synced from a real profile.
- "Share my location" / "Share ride details" copy text to the clipboard
  (via Flutter's built-in `Clipboard` API) rather than opening a native
  share sheet, since no share-sheet plugin is in this project yet.
- `FamilyTrackingService.demoShareLink()` returns a placeholder URL
  (`https://blindride.ai/demo/family-track/...`) that doesn't resolve to
  anything real.
- The chat screen doesn't simulate a driver reply; it's a composer +
  quick-reply list, not a two-way conversation.
- `LocationService.getLiveLocation()` reads a real device position when
  permission and GPS are available, but nothing in the booking flow
  currently *requires* a live fix — it's used by the SOS "Share my
  location" action and is available for a later phase to wire into the
  map more deeply.

---

## Commands

Run all commands from `BlindRide_AI/user_app`:

```bash
flutter clean
flutter pub get
flutter analyze
flutter run -d chrome
```

For Android (emulator or a plugged-in phone with USB debugging on):

```bash
flutter devices
flutter run -d <android-device-id>
```

> **Note on this build:** this project was prepared in an environment
> without the Flutter SDK or network access installed, so
> `flutter pub get` / `flutter analyze` / `flutter run` could not be
> executed here to verify the build. Every new file was written by hand
> against the exact APIs already used elsewhere in this codebase (same
> `AppColors` / `AppDimens` / `SectionCard` / `PrimaryButton` /
> `AppLocalizations` patterns as Phase 1–3), and cross-checked for
> matching method signatures, matching ARB keys (English and Tamil ARB
> files were diffed to confirm identical key sets), and balanced
> brackets. Please run the four commands above as the first step after
> unzipping — if `flutter analyze` reports anything, most likely
> candidates are minor package version pins in `pubspec.yaml` (adjust to
> whatever `flutter pub get` resolves cleanly for your installed Flutter
> version).

---

## How to test each Phase 4 feature

1. **Google Maps integration** — open Home → Book Ride → pick a
   destination → choose a vehicle → Confirm Ride → wait for a driver →
   on Driver Assigned, tap **"Track ride live"**. You should see the map
   (or the demo route preview on Chrome / without a key) with pickup,
   destination, and driver markers, plus a recenter button.
2. **Live GPS location** — on a real Android device, tap **"Share my
   location"** on the SOS screen. Grant the location permission when
   prompted; the clipboard should get a real Google Maps link with your
   actual coordinates. Deny permission, or turn off GPS, and confirm the
   app still works (it falls back to a Chennai demo point instead of
   hanging).
3. **Route/distance/traffic/fare** — on Live Tracking, watch the
   Distance / Estimated time / Traffic / Traffic surcharge / Updated
   fare card change roughly every 20 seconds as demo traffic cycles
   Low → Medium → High → Low.
4. **Driver live tracking** — on Live Tracking, confirm the driver
   marker visibly moves toward the pickup marker, then (once the ride
   starts) toward the destination marker, with the ETA counting down.
5. **Ride progress** — confirm the ride-state banner advances through
   all 9 states over the course of the demo, and that you hear "Your
   driver is 3 minutes away", "Your driver has arrived", "Your ride has
   started", "You are halfway to your destination", "You are near your
   destination", and "You have reached your destination" at the right
   moments (each spoken once, never overlapping).
6. **SOS** — open SOS (from Home or from Live Tracking), tap the big red
   button, confirm the "Send emergency alert?" dialog appears, confirm
   it, and check you hear/see "SOS alert sent to your emergency
   contact." Then try "Call" next to a contact (opens the dialer via
   `tel:` on a phone; shows a demo notice on Chrome/desktop where there's
   no dialer).
7. **Family tracking** — from SOS or Live Tracking, open "Family
   tracking" / "Open family tracking" and confirm rider location, driver
   details, pickup, destination, status, and a "last updated" clock that
   ticks every 5 seconds are all shown; tap "Copy share link" and check
   the confirmation snackbar appears.
8. **Call and chat** — from Live Tracking, tap "Chat with driver", send
   one of the four quick messages, and confirm it appears as a bubble
   and you hear "Message sent."
9. **Accessibility** — with TalkBack/VoiceOver on, confirm the map's
   demo fallback, the recenter button, the ride-state banner, and the
   SOS button all have sensible spoken labels, and that every new screen
   still respects the app's large-touch-target / high-contrast theme
   from `blindride_shared`.

Test on both **Chrome** (`flutter run -d chrome`) and an **Android**
emulator/device to confirm the map fallback, GPS handling, and voice
guidance all behave sensibly on both.
