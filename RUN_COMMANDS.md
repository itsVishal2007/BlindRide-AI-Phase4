# RUN_COMMANDS.md

Exact commands to set up, run, and build every part of BlindRide AI Phase 1.
Run all commands from the `BlindRide_AI/` root unless a `cd` is shown.

Requires: Flutter SDK 3.22+ (Dart 3.3+), installed and on your `PATH`.
Verify with:

```bash
flutter --version
```

---

## 1. One-time setup

### 1.1 Get packages for the shared package and every app

```bash
cd shared && flutter pub get && cd ..
cd user_app && flutter pub get && cd ..
cd driver_app && flutter pub get && cd ..
cd admin_panel && flutter pub get && cd ..
```

### 1.2 Generate the localization classes (English + Tamil)

`flutter pub get` triggers `flutter gen-l10n` automatically because each
app's `pubspec.yaml` has `flutter: generate: true`. To regenerate manually
at any time:

```bash
cd user_app && flutter gen-l10n && cd ..
cd driver_app && flutter gen-l10n && cd ..
cd admin_panel && flutter gen-l10n && cd ..
```

### 1.3 Android local.properties (one-time, per machine)

Android Studio creates this automatically on first open. To create it by
hand, copy the example and fill in your paths:

```bash
cp user_app/android/local.properties.example user_app/android/local.properties
cp driver_app/android/local.properties.example driver_app/android/local.properties
cp admin_panel/android/local.properties.example admin_panel/android/local.properties
```

Then edit each `local.properties` and set `sdk.dir` and `flutter.sdk` to
your local Android SDK and Flutter SDK install paths.

### 1.4 iOS pods (macOS only, one-time per app)

```bash
cd user_app/ios && pod install && cd ../..
cd driver_app/ios && pod install && cd ../..
cd admin_panel/ios && pod install && cd ../..
```

---

## 2. Firebase project keys

Create a Firebase project at https://console.firebase.google.com, register
an Android app, iOS app, and Web app inside it, then copy the resulting
values into the `--dart-define` flags shown below (replace the example
values). Until you do this, every app still runs — it shows a "Firebase is
not configured yet" notice on its login screen instead of crashing.

Environment variable reference (from `shared/lib/env/env_config.dart`):

```
FIREBASE_API_KEY
FIREBASE_APP_ID
FIREBASE_MESSAGING_SENDER_ID
FIREBASE_PROJECT_ID
FIREBASE_STORAGE_BUCKET
FIREBASE_AUTH_DOMAIN        (web only)
FIREBASE_IOS_BUNDLE_ID      (iOS only)
MAPS_API_KEY
API_BASE_URL
ENVIRONMENT                 (dev | staging | prod)
```

Tip: put these in a JSON file and pass `--dart-define-from-file=env/dev.json`
instead of repeating every flag on the command line. Each app ships
`env/dev.json.example` and `env/prod.json.example` — copy them and fill in
your real values:

```bash
cp user_app/env/dev.json.example user_app/env/dev.json
cp driver_app/env/dev.json.example driver_app/env/dev.json
cp admin_panel/env/dev.json.example admin_panel/env/dev.json
```

Example file contents:

```json
{
  "ENVIRONMENT": "dev",
  "FIREBASE_API_KEY": "AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
  "FIREBASE_APP_ID": "1:1234567890:android:abcdef1234567890",
  "FIREBASE_MESSAGING_SENDER_ID": "1234567890",
  "FIREBASE_PROJECT_ID": "blindride-ai-dev",
  "FIREBASE_STORAGE_BUCKET": "blindride-ai-dev.appspot.com",
  "MAPS_API_KEY": "AIzaSyYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY"
}
```

---

## 3. Run each app locally

### user_app

```bash
cd user_app
flutter run -d chrome --dart-define-from-file=env/dev.json
# or a connected Android device/emulator:
flutter run -d android --dart-define-from-file=env/dev.json
# or iOS simulator (macOS only):
flutter run -d ios --dart-define-from-file=env/dev.json
```

### driver_app

```bash
cd driver_app
flutter run -d chrome --dart-define-from-file=env/dev.json
flutter run -d android --dart-define-from-file=env/dev.json
flutter run -d ios --dart-define-from-file=env/dev.json
```

### admin_panel (Flutter Web)

```bash
cd admin_panel
flutter run -d chrome --dart-define-from-file=env/dev.json
```

Without a Firebase config file yet, you can still launch every app to see
the full UI shell:

```bash
cd user_app && flutter run -d chrome
```

---

## 4. Build for release

### Android APK / App Bundle

```bash
cd user_app
flutter build apk --release --dart-define-from-file=env/prod.json
flutter build appbundle --release --dart-define-from-file=env/prod.json
```

(Repeat with `cd driver_app` / `cd admin_panel`.)

### iOS (macOS only)

```bash
cd user_app
flutter build ios --release --dart-define-from-file=env/prod.json
```

### Web

```bash
cd admin_panel
flutter build web --release --dart-define-from-file=env/prod.json
```

The compiled site is written to `admin_panel/build/web`.

---

## 5. Deploy admin_panel to Firebase Hosting

```bash
npm install -g firebase-tools   # one-time
firebase login
cd admin_panel
flutter build web --release --dart-define-from-file=env/prod.json
cd ..
firebase deploy --only hosting --project <your-firebase-project-id>
```

This uses the `firebase.json` at the repository root, which points
Hosting at `admin_panel/build/web`. Copy `firebase/.firebaserc.example`
to `.firebaserc` at the root and fill in your project ID first.

---

## 6. Static analysis

```bash
cd shared && flutter analyze && cd ..
cd user_app && flutter analyze && cd ..
cd driver_app && flutter analyze && cd ..
cd admin_panel && flutter analyze && cd ..
```

---

## 7. Quick reference: platform support matrix

| App | Android | iOS | Web |
|---|---|---|---|
| user_app | ✅ | ✅ | ✅ |
| driver_app | ✅ | ✅ | ✅ |
| admin_panel | ✅ (parity build) | ✅ (parity build) | ✅ (primary target) |
