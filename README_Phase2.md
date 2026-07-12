# BlindRide AI — Phase 2

Phase 2 turns the `user_app` shell from Phase 1 into a working, voice-first
rider journey: language selection → voice/typed login → OTP → home, plus
an accessible home screen with Book Ride, My Rides, Emergency SOS, Speak
Instructions, and Settings.

`driver_app` and `admin_panel` are untouched in this phase, aside from the
one shared, additive theme helper described below.

## Files modified

### `shared/` (blindride_shared package)
- `lib/theme/app_theme.dart` — added `AppTheme.highContrast()`, a new
  black/yellow max-contrast theme. Purely additive; `AppTheme.light()`
  and `AppTheme.dark()` are unchanged.
- `lib/constants/app_constants.dart` — added two new pref keys:
  `prefKeyHighContrast`, `prefKeyLanguageSelected`.
- `lib/widgets/voice_action_card.dart` — **new.** Reusable large,
  high-contrast, screen-reader-friendly action card (icon + label +
  chevron) used by the Home Screen.
- `lib/blindride_shared.dart` — exports `voice_action_card.dart`.

### `user_app/`
- `pubspec.yaml` — added `flutter_tts`, `speech_to_text`,
  `shared_preferences`.
- `android/app/src/main/AndroidManifest.xml` — added
  `RECORD_AUDIO` permission (required by `speech_to_text`).
- `ios/Runner/Info.plist` — added `NSMicrophoneUsageDescription` and
  `NSSpeechRecognitionUsageDescription`.
- `lib/main.dart` — now also loads the persisted high-contrast setting
  before `runApp`.
- `lib/app.dart` — theme now reacts to the high-contrast toggle in
  addition to the existing locale switch.
- `lib/routes/app_router.dart` — added routes: `/language` (language
  selection, new initial screen after splash), `/otp`, `/book-ride`,
  `/sos`, `/settings`.
- `lib/screens/splash_screen.dart` — now routes to `/language` instead of
  straight to `/login`.
- `lib/screens/login_screen.dart` — rewritten as a voice-first login: big
  mic button (speech_to_text) alongside manual typing, Indian mobile
  number validation, navigates to the OTP screen instead of straight to
  home.
- `lib/screens/home_screen.dart` — rewritten with the 5 large accessible
  cards required by Phase 2 (Book Ride, My Rides, Emergency SOS, Speak
  Instructions, Settings), each speaking its label via TTS on activation.
- `lib/l10n/app_en.arb` / `lib/l10n/app_ta.arb` — extended with every new
  string used by Phase 2 screens (both files kept in exact key parity).

### New files
- `lib/screens/language_selection_screen.dart` — Tamil/English selector
  shown on first launch, speaks both welcome prompts automatically.
- `lib/screens/otp_screen.dart` — 6-box OTP entry with demo-mode fallback.
- `lib/screens/book_ride_screen.dart` — destination entry (voice or
  typed) reached from the Book Ride card.
- `lib/screens/emergency_sos_screen.dart` — large SOS button reached from
  the Emergency SOS card.
- `lib/screens/settings_screen.dart` — language switcher, high-contrast
  toggle, replay-instructions button.
- `lib/services/tts_service.dart` — `flutter_tts` wrapper: Tamil/English
  voice selection, unsupported-voice fallback to `en-US`, `stop()` called
  from every screen's `dispose()`.
- `lib/services/auth_service.dart` — Indian mobile number validation +
  demo OTP (`123456`) verification, written so swapping in real Firebase
  Phone Auth later only touches this one file.
- `lib/services/app_settings_controller.dart` — persists the
  high-contrast toggle via `shared_preferences`.

## New packages

| Package | Why |
|---|---|
| `flutter_tts` | Text-to-speech for every screen's spoken instructions (English + Tamil). |
| `speech_to_text` | Voice input for the login screen's phone number and the book-ride destination field. |
| `shared_preferences` | Persists the selected language and the high-contrast setting across launches. |

No other packages were added — Firebase, go_router, and google_fonts were
already part of Phase 1.

## How to run

```bash
cd BlindRide_AI/shared && flutter pub get && cd ..
cd user_app && flutter pub get && flutter gen-l10n && cd ..

# Chrome
cd user_app && flutter run -d chrome && cd ..

# Android device/emulator
cd user_app && flutter run -d android && cd ..
```

Firebase is optional in Phase 2 — every OTP is verified against the fixed
demo code below when `EnvConfig.isFirebaseConfigured` is false (i.e. when
no `--dart-define` Firebase keys are supplied). See `RUN_COMMANDS.md` at
the repo root for the full Firebase setup if you want to test with real
keys later.

## How to test

1. **Language selection** — launch the app. After the splash screen you
   should hear the English prompt, then the Tamil prompt, spoken
   automatically. Tap "தமிழ்" or "English"; the whole app switches to that
   language immediately.
2. **Voice login** — on the login screen, tap the large microphone and
   say a 10-digit number (e.g. "9 8 7 6 5 4 3 2 1 0"); the phone field
   should fill in as you speak. You can also just type the number.
   Tapping Continue with fewer than 10 valid digits speaks/shows an
   "invalid phone number" message instead of proceeding.
3. **Demo OTP** — on the OTP screen, enter `1 2 3 4 5 6` across the 6
   boxes (auto-advances per digit). It verifies and speaks a success
   message, then opens the Home Screen. Any other code shows/speaks
   "Incorrect code" and clears the boxes.
4. **Chrome** — `flutter run -d chrome`. Chrome will prompt for
   microphone permission the first time you tap a mic button; TTS uses
   the browser's built-in speech synthesis voices.
5. **Android** — `flutter run -d android`. Android will prompt for the
   `RECORD_AUDIO` permission the first time you tap a mic button.
6. **Home screen cards** — tap each of Book Ride, My Rides, Emergency
   SOS, Speak Instructions, and Settings; each should speak its own label
   before/while navigating (Speak Instructions speaks the full app
   overview in place, without navigating away).
7. **Settings** — toggle "High contrast mode" to see the black/yellow
   theme apply instantly across the whole app; toggle language here too.

## Known limitations (by design, for a later phase)

- Ride matching, live driver tracking, and Firestore-backed ride history
  are still placeholders (`Book Ride` just simulates a search; `My Rides`
  still shows the Phase 1 empty state).
- OTP verification is DEMO MODE only; `lib/services/auth_service.dart` has
  `TODO(firebase)` markers showing exactly where to plug in
  `FirebaseAuth.instance.verifyPhoneNumber` / `signInWithCredential` once
  a real Firebase project is configured.
- `driver_app` and `admin_panel` do not yet have their own voice-first
  screens; Phase 2 scope is `user_app` only, per the rider-facing
  accessibility requirements.
