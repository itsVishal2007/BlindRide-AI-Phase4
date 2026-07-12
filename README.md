# BlindRide AI — Phase 1

Phase 1 delivers the complete project scaffold for the BlindRide AI ride-hailing
platform: three Flutter applications sharing one design system, one
localisation strategy (English + Tamil), and one Firebase project.

> **Scope note:** this is Phase 1 only — project structure, theming,
> localisation, routing, shared widgets, and a Firebase/environment
> bootstrap that runs without crashing even before real Firebase keys are
> supplied. Ride-matching logic, live Firestore data, and payments are
> out of scope for this phase.

## Root structure

```
BlindRide_AI/
├── shared/            # blindride_shared: theme, constants, widgets, env config, Firebase bootstrap
│   ├── lib/
│   │   ├── constants/  # AppColors, AppDimens, AppConstants
│   │   ├── theme/      # Material 3 ThemeData (light + dark)
│   │   ├── widgets/    # PrimaryButton, AppTextField, SectionCard, EmptyState, LoadingIndicator
│   │   ├── env/        # EnvConfig (--dart-define based configuration)
│   │   ├── firebase/   # FirebaseService (builds FirebaseOptions from EnvConfig)
│   │   └── locale/     # LocaleController (runtime English/Tamil switch)
│   └── pubspec.yaml
│
├── user_app/           # Rider app (Android, iOS, Web)
├── driver_app/         # Driver app (Android, iOS, Web)
├── admin_panel/        # Admin console (Flutter Web, + Android/iOS for parity)
│
├── firebase/           # firebase.json + .firebaserc.example for Hosting/Firestore config
├── RUN_COMMANDS.md     # exact commands to install, run, and build every app
└── README.md
```

Each of the three apps follows the same internal layout:

```
<app>/
├── android/            # Gradle project (Kotlin, Material launch theme, real launcher icons)
├── ios/                 # Xcode project resources (Info.plist, AppDelegate.swift, Podfile, AppIcon set)
├── web/                 # index.html, manifest.json, real generated PNG icons
├── lib/
│   ├── main.dart         # Entry point: initialises Firebase, then runs the App widget
│   ├── app.dart           # MaterialApp.router: theme, locale, routing wiring
│   ├── firebase_init.dart # Per-app Firebase bootstrap wrapper
│   ├── routes/app_router.dart # go_router configuration + route path constants
│   ├── l10n/
│   │   ├── app_en.arb     # English strings
│   │   └── app_ta.arb     # Tamil strings
│   ├── widgets/           # App-specific shell (bottom nav / side nav)
│   └── screens/           # Splash, login, and role-specific screens
├── pubspec.yaml
├── l10n.yaml
├── analysis_options.yaml
└── .gitignore
```

## Applications

| App | Platform targets | Navigation | Purpose |
|---|---|---|---|
| `user_app` | Android, iOS, Web | Bottom navigation (Home / Rides / Profile) | Riders search a destination and book a ride |
| `driver_app` | Android, iOS, Web | Bottom navigation (Home / Trips / Earnings / Profile) | Drivers go online/offline and track earnings |
| `admin_panel` | Web (primary), Android, iOS | Side navigation rail (Dashboard / Users / Drivers / Rides / Settings) | Operators monitor the whole platform |

## Design system

- **Material 3** (`useMaterial3: true`) light + dark themes defined once in
  `shared/lib/theme/app_theme.dart` and reused by all three apps.
- **Typography** via Google Fonts (`Noto Sans`, which fully covers Tamil
  glyphs alongside Latin script).
- **Reusable widgets**: `PrimaryButton`, `AppTextField`, `SectionCard`,
  `EmptyState`, `LoadingIndicator` — all theme-aware, all shared.

## Localisation

Every app ships `app_en.arb` and `app_ta.arb` under `lib/l10n/`, generated
into `lib/l10n/generated/app_localizations.dart` via `flutter gen-l10n`
(configured per-app in `l10n.yaml`). Users can switch language at runtime
from the Profile/Settings screen using the shared `LocaleController`.

## Firebase & environment configuration

No secrets are hard-coded anywhere in this repository. `shared/lib/env/env_config.dart`
reads everything (Firebase keys, Maps key, API base URL, environment name)
from `--dart-define` values at build/run time. `shared/lib/firebase/firebase_service.dart`
turns those values into `FirebaseOptions` and calls `Firebase.initializeApp`.
If keys are not supplied, apps still launch normally and show an inline
notice on the login screen instead of throwing — see `EnvConfig.isFirebaseConfigured`.

See **RUN_COMMANDS.md** for the exact commands, including how to pass real
Firebase project keys once you have created a Firebase project.

## Firestore collections (shared schema, referenced only — not created in Phase 1)

Defined as constants in `AppConstants` for consistent naming once backend
logic is added in a later phase: `users`, `drivers`, `rides`, `vehicles`,
`admins`, `app_settings`.
