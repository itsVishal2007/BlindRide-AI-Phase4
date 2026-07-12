// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'BlindRide';

  @override
  String get splashTagline => 'Your ride, on time, every time.';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name!';
  }

  @override
  String get homeWhereTo => 'Where would you like to go?';

  @override
  String get homeSearchDestination => 'Search destination';

  @override
  String get homeBookRide => 'Book a ride';

  @override
  String get homeRecentRides => 'Recent rides';

  @override
  String get homeNoRecentRides => 'You have no recent rides yet.';

  @override
  String get homeWelcomeSpoken =>
      'Home screen. Book a ride, view your rides, emergency S O S, speak instructions, or settings.';

  @override
  String get homeCardBookRide => 'Book Ride';

  @override
  String get homeCardBookRideHint => 'Double tap to book a new ride';

  @override
  String get homeCardMyRides => 'My Rides';

  @override
  String get homeCardMyRidesHint => 'Double tap to view your ride history';

  @override
  String get homeCardSos => 'Emergency SOS';

  @override
  String get homeCardSosHint => 'Double tap to send an emergency alert';

  @override
  String get homeCardSpeakInstructions => 'Speak Instructions';

  @override
  String get homeCardSpeakInstructionsHint =>
      'Double tap to hear how to use this app';

  @override
  String get homeCardSettings => 'Settings';

  @override
  String get homeCardSettingsHint =>
      'Double tap to open language and accessibility settings';

  @override
  String get navHome => 'Home';

  @override
  String get navRides => 'Rides';

  @override
  String get navProfile => 'Profile';

  @override
  String get authLoginTitle => 'Welcome back';

  @override
  String get authLoginSubtitle => 'Log in to continue booking rides.';

  @override
  String get authPhoneLabel => 'Phone number';

  @override
  String get authContinue => 'Continue';

  @override
  String get authVoicePrompt =>
      'Say or type your 10 digit phone number, then tap continue.';

  @override
  String get authMicIdle => 'Tap the microphone to speak your phone number';

  @override
  String get authMicListening => 'Listening... speak your phone number now';

  @override
  String get authMicUnavailable =>
      'Voice input is not available on this device. Please type your phone number.';

  @override
  String get authPhoneInvalid =>
      'Please enter a valid 10 digit Indian mobile number.';

  @override
  String get otpTitle => 'Verify your number';

  @override
  String otpSubtitle(String phone) {
    return 'Enter the 6 digit code sent to $phone';
  }

  @override
  String get otpDemoModeNotice =>
      'Demo mode: Firebase is not configured yet. Use code 123456.';

  @override
  String get otpBoxesSemanticLabel => '6 digit one time password entry';

  @override
  String get otpVerify => 'Verify';

  @override
  String get otpIncomplete => 'Please enter all 6 digits.';

  @override
  String get otpIncorrect => 'Incorrect code. Please try again.';

  @override
  String get otpSuccessSpoken =>
      'Verified successfully. Opening your home screen.';

  @override
  String get bookRideTitle => 'Book a ride';

  @override
  String get bookRideSubtitle => 'Say or type where you would like to go.';

  @override
  String get bookRideDestinationLabel => 'Destination';

  @override
  String get bookRideConfirm => 'Confirm ride';

  @override
  String get bookRideConfirmedSpoken =>
      'Searching for a nearby driver for your ride.';

  @override
  String get bookRidePickupLabel => 'Pickup location';

  @override
  String get bookRideDetectingPickupSpoken => 'Detecting your pickup location.';

  @override
  String get bookRideDestinationHint => 'e.g. Chennai Central, Anna Nagar';

  @override
  String get bookRideFindRides => 'Find rides';

  @override
  String bookRideDestinationSetSpoken(String destination) {
    return 'Destination set to $destination. Finding vehicles.';
  }

  @override
  String get bookRideSearchResultsSection => 'Search results';

  @override
  String get bookRideFavouritesSection => 'Favourite locations';

  @override
  String get bookRideRecentSection => 'Recent locations';

  @override
  String get vehicleSelectTitle => 'Choose a vehicle';

  @override
  String get vehicleSelectSubtitle =>
      'Choose a vehicle. Fares and arrival times are shown for each option.';

  @override
  String vehicleSelectRouteLabel(String pickup, String destination) {
    return '$pickup to $destination';
  }

  @override
  String vehicleSelectedSpoken(String vehicle, String fare) {
    return 'You selected $vehicle. Estimated fare is $fare.';
  }

  @override
  String get vehicleSelectContinue => 'Continue';

  @override
  String get confirmRideTitle => 'Confirm ride';

  @override
  String get confirmRideTripSection => 'Trip details';

  @override
  String get confirmRideVehicleLabel => 'Vehicle';

  @override
  String get confirmRideEtaLabel => 'Estimated arrival';

  @override
  String confirmRideEtaValue(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get confirmRideFareSection => 'Fare breakdown';

  @override
  String get confirmRideButton => 'Confirm ride';

  @override
  String confirmRideSpoken(String vehicle, String fare) {
    return 'You selected $vehicle. Estimated fare is $fare. Press Confirm Ride.';
  }

  @override
  String get searchDriverTitle => 'Finding your driver';

  @override
  String get searchDriverSpoken => 'Searching nearby drivers. Please wait.';

  @override
  String get searchDriverWaitHint => 'This usually takes a few seconds.';

  @override
  String get driverAssignedTitle => 'Driver assigned';

  @override
  String driverAssignedSpoken(String name, int minutes) {
    return 'Driver $name has been assigned. Arriving in $minutes minutes.';
  }

  @override
  String driverAssignedArrival(int minutes) {
    return 'Arriving in $minutes minutes';
  }

  @override
  String get driverAssignedCall => 'Call';

  @override
  String get driverAssignedChat => 'Chat';

  @override
  String get driverAssignedCallDemoNotice =>
      'Demo mode: calling is not connected yet.';

  @override
  String get driverAssignedChatDemoNotice =>
      'Demo mode: chat is not connected yet.';

  @override
  String get driverAssignedCancelRide => 'Cancel ride';

  @override
  String get driverAssignedCancelConfirmTitle => 'Cancel this ride?';

  @override
  String get driverAssignedCancelConfirmBody =>
      'Your driver will be notified and this ride will be cancelled.';

  @override
  String get driverAssignedCancelledSpoken => 'Your ride has been cancelled.';

  @override
  String get driverAssignedManageSection => 'Manage this ride';

  @override
  String get driverAssignedEditRide => 'Edit ride';

  @override
  String get driverAssignedChangeVehicle => 'Change vehicle';

  @override
  String get driverAssignedRebookRide => 'Rebook ride';

  @override
  String get sosTitle => 'Emergency SOS';

  @override
  String get sosSubtitle =>
      'Tap the large red button to alert your emergency contacts and BlindRide support.';

  @override
  String get sosButtonLabel => 'Send emergency alert';

  @override
  String get sosConfirmSpoken => 'Emergency alert sent. Help is on the way.';

  @override
  String get sosCancel => 'Cancel';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguageSection => 'Language / மொழி';

  @override
  String get settingsHighContrast => 'High contrast mode';

  @override
  String get settingsReplayInstructions => 'Replay app instructions';

  @override
  String get settingsReplayFullSpoken =>
      'BlindRide lets you book a ride, view your rides, send an emergency alert, and change settings, all from the home screen. Tap any card to hear it and open it.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonReplayInstructions => 'Replay instructions';

  @override
  String get firebaseNotConfigured =>
      'Firebase is not configured yet. Add your project keys via --dart-define to enable live data.';

  @override
  String get driverAssignedTrackRide => 'Track ride live';

  @override
  String get liveTrackingTitle => 'Track Your Ride';

  @override
  String get liveTrackingDistance => 'Distance';

  @override
  String get liveTrackingEta => 'Estimated time';

  @override
  String get liveTrackingTraffic => 'Traffic';

  @override
  String get liveTrackingSurcharge => 'Traffic surcharge';

  @override
  String get liveTrackingUpdatedFare => 'Updated fare';

  @override
  String liveTrackingDriverEtaMinutes(int minutes) {
    return 'Driver arriving in $minutes minutes';
  }

  @override
  String get liveTrackingCall => 'Call driver';

  @override
  String get liveTrackingChat => 'Chat with driver';

  @override
  String get liveTrackingSos => 'Emergency SOS';

  @override
  String get liveTrackingFamilyTracking => 'Family tracking';

  @override
  String get liveTrackingCompletedTitle => 'You\'ve arrived!';

  @override
  String get liveTrackingCompletedBody =>
      'Thanks for riding with BlindRide. Have a safe day.';

  @override
  String get liveTrackingBackHome => 'Back to Home';

  @override
  String get rideStateDriverSearching => 'Looking for a driver';

  @override
  String get rideStateDriverAssigned => 'Driver assigned';

  @override
  String get rideStateDriverArriving => 'Driver is on the way';

  @override
  String get rideStateDriverArrived => 'Driver has arrived';

  @override
  String get rideStateRideStarted => 'Ride started';

  @override
  String get rideStateRideInProgress => 'Ride in progress';

  @override
  String get rideStateNearDestination => 'Near destination';

  @override
  String get rideStateRideCompleted => 'Ride completed';

  @override
  String get rideStateRideCancelled => 'Ride cancelled';

  @override
  String get voiceDriverClose => 'Your driver is 3 minutes away.';

  @override
  String get voiceDriverArrived => 'Your driver has arrived.';

  @override
  String get voiceRideStarted => 'Your ride has started.';

  @override
  String get voiceHalfway => 'You are halfway to your destination.';

  @override
  String get voiceNearDestination => 'You are near your destination.';

  @override
  String get voiceRideCompleted => 'You have reached your destination.';

  @override
  String get sosConfirmTitle => 'Send emergency alert?';

  @override
  String get sosConfirmBody =>
      'This will notify your emergency contact and share your location. Only confirm if you need help.';

  @override
  String get sosConfirmYes => 'Yes, send SOS';

  @override
  String get sosSentSnackbar => 'SOS alert sent to your emergency contact.';

  @override
  String get sosContactsSection => 'Emergency contacts';

  @override
  String get sosCallContact => 'Call';

  @override
  String get sosShareLocation => 'Share my location';

  @override
  String get sosLocationCopied =>
      'Location copied. Share it with someone you trust.';

  @override
  String get sosShareRideDetails => 'Share ride details';

  @override
  String get sosRideDetailsCopied => 'Ride details copied to clipboard.';

  @override
  String get sosNoActiveRide => 'You have no active ride to share right now.';

  @override
  String get sosOpenFamilyTracking => 'Open family tracking';

  @override
  String get sosDemoNotice => 'Demo mode: no real call or message was sent.';

  @override
  String get familyTrackingTitle => 'Family Tracking';

  @override
  String get familyTrackingSubtitle =>
      'Share this view with a family member so they can follow your ride.';

  @override
  String get familyTrackingRiderLocation => 'Rider location';

  @override
  String get familyTrackingDriverSection => 'Driver';

  @override
  String get familyTrackingStatus => 'Ride status';

  @override
  String get familyTrackingLastUpdated => 'Last updated';

  @override
  String get familyTrackingNoRide =>
      'No active ride right now. Once you book a ride, it will appear here.';

  @override
  String get familyTrackingShareLink => 'Copy share link';

  @override
  String get familyTrackingLinkCopied => 'Share link copied to clipboard.';

  @override
  String get chatTitle => 'Chat with driver';

  @override
  String get chatNoDriver => 'No driver assigned yet.';

  @override
  String get chatQuickWaiting => 'I am waiting at the pickup point';

  @override
  String get chatQuickCallMe => 'Please call me';

  @override
  String get chatQuickAccessibility => 'I need accessibility assistance';

  @override
  String get chatQuickCannotFind => 'I cannot find the vehicle';

  @override
  String get chatInputHint => 'Type a message';

  @override
  String get chatSend => 'Send';

  @override
  String get chatMessageSentSpoken => 'Message sent.';

  @override
  String get locationPermissionDenied =>
      'Location permission denied. You can enter your pickup manually.';

  @override
  String get locationPermissionDeniedForever =>
      'Location permission is permanently denied. Please enable it from system settings.';

  @override
  String get locationServiceDisabled =>
      'Location services are turned off. Please enable GPS.';

  @override
  String get locationTimeout =>
      'Could not get your location in time. Using an approximate location instead.';

  @override
  String get locationManualPickup => 'Enter pickup manually';

  @override
  String get locationFetching => 'Getting your live location...';
}
