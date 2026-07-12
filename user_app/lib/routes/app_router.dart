import 'package:go_router/go_router.dart';

import '../models/driver.dart';
import '../models/driver_assigned_args.dart';
import '../models/ride_booking.dart';
import '../screens/splash_screen.dart';
import '../screens/language_selection_screen.dart';
import '../screens/login_screen.dart';
import '../screens/otp_screen.dart';
import '../screens/home_screen.dart';
import '../screens/rides_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/book_ride_screen.dart';
import '../screens/vehicle_selection_screen.dart';
import '../screens/confirm_ride_screen.dart';
import '../screens/search_driver_screen.dart';
import '../screens/driver_assigned_screen.dart';
import '../screens/live_tracking_screen.dart';
import '../screens/chat_driver_screen.dart';
import '../screens/family_tracking_screen.dart';
import '../screens/emergency_sos_screen.dart';
import '../screens/settings_screen.dart';
import '../widgets/main_shell.dart';

/// Route path constants for user_app. Kept as plain strings (not enums)
/// so they can be used directly with [GoRouter] and `context.go(...)`.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String languageSelection = '/language';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String home = '/home';
  static const String rides = '/rides';
  static const String profile = '/profile';
  static const String bookRide = '/book-ride';
  static const String vehicleSelection = '/vehicle-selection';
  static const String confirmRide = '/confirm-ride';
  static const String searchDriver = '/search-driver';
  static const String driverAssigned = '/driver-assigned';
  static const String liveTracking = '/live-tracking';
  static const String chatDriver = '/chat-driver';
  static const String familyTracking = '/family-tracking';
  static const String emergencySos = '/sos';
  static const String settings = '/settings';
}

/// Centralised router for user_app. A [StatefulShellRoute] is not required
/// yet (no auth-gated redirect logic beyond the splash check), but the
/// bottom-navigation shell is already wired up via [MainShell].
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.languageSelection,
      name: 'language',
      builder: (context, state) => const LanguageSelectionScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.otp,
      name: 'otp',
      builder: (context, state) => OtpScreen(
        phoneNumber: (state.extra as String?) ?? '',
      ),
    ),
    GoRoute(
      path: AppRoutes.bookRide,
      name: 'bookRide',
      builder: (context, state) => const BookRideScreen(),
    ),
    GoRoute(
      path: AppRoutes.vehicleSelection,
      name: 'vehicleSelection',
      builder: (context, state) => VehicleSelectionScreen(
        booking: state.extra as RideBooking,
      ),
    ),
    GoRoute(
      path: AppRoutes.confirmRide,
      name: 'confirmRide',
      builder: (context, state) => ConfirmRideScreen(
        booking: state.extra as RideBooking,
      ),
    ),
    GoRoute(
      path: AppRoutes.searchDriver,
      name: 'searchDriver',
      builder: (context, state) => SearchDriverScreen(
        booking: state.extra as RideBooking,
      ),
    ),
    GoRoute(
      path: AppRoutes.driverAssigned,
      name: 'driverAssigned',
      builder: (context, state) => DriverAssignedScreen(
        args: state.extra as DriverAssignedArgs,
      ),
    ),
    GoRoute(
      path: AppRoutes.liveTracking,
      name: 'liveTracking',
      builder: (context, state) => LiveTrackingScreen(
        args: state.extra as DriverAssignedArgs,
      ),
    ),
    GoRoute(
      path: AppRoutes.chatDriver,
      name: 'chatDriver',
      builder: (context, state) => ChatDriverScreen(
        driver: state.extra as Driver?,
      ),
    ),
    GoRoute(
      path: AppRoutes.familyTracking,
      name: 'familyTracking',
      builder: (context, state) => FamilyTrackingScreen(
        args: state.extra as DriverAssignedArgs?,
      ),
    ),
    GoRoute(
      path: AppRoutes.emergencySos,
      name: 'emergencySos',
      builder: (context, state) => EmergencySosScreen(
        args: state.extra as DriverAssignedArgs?,
      ),
    ),
    GoRoute(
      path: AppRoutes.settings,
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainShell(
        currentPath: state.uri.path,
        child: child,
      ),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          name: 'home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.rides,
          name: 'rides',
          builder: (context, state) => const RidesScreen(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          name: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
  ],
);
