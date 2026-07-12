import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ta')
  ];

  /// The application title shown in the OS task switcher
  ///
  /// In en, this message translates to:
  /// **'BlindRide'**
  String get appTitle;

  /// Tagline shown on the splash screen
  ///
  /// In en, this message translates to:
  /// **'Your ride, on time, every time.'**
  String get splashTagline;

  /// Greeting shown on the home screen
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}!'**
  String homeGreeting(String name);

  /// Prompt asking the rider for a destination
  ///
  /// In en, this message translates to:
  /// **'Where would you like to go?'**
  String get homeWhereTo;

  /// Hint text for the destination search field
  ///
  /// In en, this message translates to:
  /// **'Search destination'**
  String get homeSearchDestination;

  /// Primary call-to-action button label
  ///
  /// In en, this message translates to:
  /// **'Book a ride'**
  String get homeBookRide;

  /// Section title for recent ride history
  ///
  /// In en, this message translates to:
  /// **'Recent rides'**
  String get homeRecentRides;

  /// Empty state message when there is no ride history
  ///
  /// In en, this message translates to:
  /// **'You have no recent rides yet.'**
  String get homeNoRecentRides;

  /// Spoken announcement when the home screen opens
  ///
  /// In en, this message translates to:
  /// **'Home screen. Book a ride, view your rides, emergency S O S, speak instructions, or settings.'**
  String get homeWelcomeSpoken;

  /// Home screen card label
  ///
  /// In en, this message translates to:
  /// **'Book Ride'**
  String get homeCardBookRide;

  /// Accessibility hint for the Book Ride card
  ///
  /// In en, this message translates to:
  /// **'Double tap to book a new ride'**
  String get homeCardBookRideHint;

  /// Home screen card label
  ///
  /// In en, this message translates to:
  /// **'My Rides'**
  String get homeCardMyRides;

  /// Accessibility hint for the My Rides card
  ///
  /// In en, this message translates to:
  /// **'Double tap to view your ride history'**
  String get homeCardMyRidesHint;

  /// Home screen card label
  ///
  /// In en, this message translates to:
  /// **'Emergency SOS'**
  String get homeCardSos;

  /// Accessibility hint for the Emergency SOS card
  ///
  /// In en, this message translates to:
  /// **'Double tap to send an emergency alert'**
  String get homeCardSosHint;

  /// Home screen card label
  ///
  /// In en, this message translates to:
  /// **'Speak Instructions'**
  String get homeCardSpeakInstructions;

  /// Accessibility hint for the Speak Instructions card
  ///
  /// In en, this message translates to:
  /// **'Double tap to hear how to use this app'**
  String get homeCardSpeakInstructionsHint;

  /// Home screen card label
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homeCardSettings;

  /// Accessibility hint for the Settings card
  ///
  /// In en, this message translates to:
  /// **'Double tap to open language and accessibility settings'**
  String get homeCardSettingsHint;

  /// Bottom navigation label for the home tab
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation label for the rides tab
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get navRides;

  /// Bottom navigation label for the profile tab
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Title shown on the login screen
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authLoginTitle;

  /// Subtitle shown on the login screen
  ///
  /// In en, this message translates to:
  /// **'Log in to continue booking rides.'**
  String get authLoginSubtitle;

  /// Label for the phone number field
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get authPhoneLabel;

  /// Continue button label on auth screens
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get authContinue;

  /// Spoken prompt on the voice login screen
  ///
  /// In en, this message translates to:
  /// **'Say or type your 10 digit phone number, then tap continue.'**
  String get authVoicePrompt;

  /// Label shown/spoken when the mic is idle
  ///
  /// In en, this message translates to:
  /// **'Tap the microphone to speak your phone number'**
  String get authMicIdle;

  /// Label shown/spoken while the mic is listening
  ///
  /// In en, this message translates to:
  /// **'Listening... speak your phone number now'**
  String get authMicListening;

  /// Spoken message when speech recognition is unavailable
  ///
  /// In en, this message translates to:
  /// **'Voice input is not available on this device. Please type your phone number.'**
  String get authMicUnavailable;

  /// Spoken/shown message for an invalid phone number
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 10 digit Indian mobile number.'**
  String get authPhoneInvalid;

  /// App bar title on the OTP screen
  ///
  /// In en, this message translates to:
  /// **'Verify your number'**
  String get otpTitle;

  /// Subtitle on the OTP screen
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digit code sent to {phone}'**
  String otpSubtitle(String phone);

  /// Notice shown when running without Firebase
  ///
  /// In en, this message translates to:
  /// **'Demo mode: Firebase is not configured yet. Use code 123456.'**
  String get otpDemoModeNotice;

  /// Accessibility label for the group of OTP boxes
  ///
  /// In en, this message translates to:
  /// **'6 digit one time password entry'**
  String get otpBoxesSemanticLabel;

  /// Verify button label on the OTP screen
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get otpVerify;

  /// Validation message for an incomplete OTP
  ///
  /// In en, this message translates to:
  /// **'Please enter all 6 digits.'**
  String get otpIncomplete;

  /// Message shown/spoken when OTP verification fails
  ///
  /// In en, this message translates to:
  /// **'Incorrect code. Please try again.'**
  String get otpIncorrect;

  /// Spoken message on successful OTP verification
  ///
  /// In en, this message translates to:
  /// **'Verified successfully. Opening your home screen.'**
  String get otpSuccessSpoken;

  /// App bar title on the book ride screen
  ///
  /// In en, this message translates to:
  /// **'Book a ride'**
  String get bookRideTitle;

  /// Spoken/shown prompt on the book ride screen
  ///
  /// In en, this message translates to:
  /// **'Say or type where you would like to go.'**
  String get bookRideSubtitle;

  /// Label for the destination field
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get bookRideDestinationLabel;

  /// Confirm button label on the book ride screen
  ///
  /// In en, this message translates to:
  /// **'Confirm ride'**
  String get bookRideConfirm;

  /// Spoken confirmation after requesting a ride
  ///
  /// In en, this message translates to:
  /// **'Searching for a nearby driver for your ride.'**
  String get bookRideConfirmedSpoken;

  /// Label for the auto-detected pickup location
  ///
  /// In en, this message translates to:
  /// **'Pickup location'**
  String get bookRidePickupLabel;

  /// Spoken/shown message while pickup location is being detected
  ///
  /// In en, this message translates to:
  /// **'Detecting your pickup location.'**
  String get bookRideDetectingPickupSpoken;

  /// Hint text for the destination field
  ///
  /// In en, this message translates to:
  /// **'e.g. Chennai Central, Anna Nagar'**
  String get bookRideDestinationHint;

  /// Button label to search rides for the typed destination
  ///
  /// In en, this message translates to:
  /// **'Find rides'**
  String get bookRideFindRides;

  /// Spoken confirmation once a destination is chosen
  ///
  /// In en, this message translates to:
  /// **'Destination set to {destination}. Finding vehicles.'**
  String bookRideDestinationSetSpoken(String destination);

  /// Section title for destination search results
  ///
  /// In en, this message translates to:
  /// **'Search results'**
  String get bookRideSearchResultsSection;

  /// Section title for favourite locations
  ///
  /// In en, this message translates to:
  /// **'Favourite locations'**
  String get bookRideFavouritesSection;

  /// Section title for recent locations
  ///
  /// In en, this message translates to:
  /// **'Recent locations'**
  String get bookRideRecentSection;

  /// App bar title on the vehicle selection screen
  ///
  /// In en, this message translates to:
  /// **'Choose a vehicle'**
  String get vehicleSelectTitle;

  /// Spoken prompt on the vehicle selection screen
  ///
  /// In en, this message translates to:
  /// **'Choose a vehicle. Fares and arrival times are shown for each option.'**
  String get vehicleSelectSubtitle;

  /// Shows the pickup and destination above the vehicle list
  ///
  /// In en, this message translates to:
  /// **'{pickup} to {destination}'**
  String vehicleSelectRouteLabel(String pickup, String destination);

  /// Spoken announcement when a vehicle card is tapped
  ///
  /// In en, this message translates to:
  /// **'You selected {vehicle}. Estimated fare is {fare}.'**
  String vehicleSelectedSpoken(String vehicle, String fare);

  /// Continue button label on the vehicle selection screen
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get vehicleSelectContinue;

  /// App bar title on the confirm ride screen
  ///
  /// In en, this message translates to:
  /// **'Confirm ride'**
  String get confirmRideTitle;

  /// Section title for pickup/destination/vehicle/ETA
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get confirmRideTripSection;

  /// Label for the selected vehicle row
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get confirmRideVehicleLabel;

  /// Label for the ETA row
  ///
  /// In en, this message translates to:
  /// **'Estimated arrival'**
  String get confirmRideEtaLabel;

  /// Formatted ETA value in minutes
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String confirmRideEtaValue(int minutes);

  /// Section title for the itemised fare breakdown
  ///
  /// In en, this message translates to:
  /// **'Fare breakdown'**
  String get confirmRideFareSection;

  /// Large primary button label on the confirm ride screen
  ///
  /// In en, this message translates to:
  /// **'Confirm ride'**
  String get confirmRideButton;

  /// Spoken announcement when the confirm ride screen opens
  ///
  /// In en, this message translates to:
  /// **'You selected {vehicle}. Estimated fare is {fare}. Press Confirm Ride.'**
  String confirmRideSpoken(String vehicle, String fare);

  /// App bar title on the search driver screen
  ///
  /// In en, this message translates to:
  /// **'Finding your driver'**
  String get searchDriverTitle;

  /// Spoken/shown message while searching for a driver
  ///
  /// In en, this message translates to:
  /// **'Searching nearby drivers. Please wait.'**
  String get searchDriverSpoken;

  /// Secondary hint shown below the searching message
  ///
  /// In en, this message translates to:
  /// **'This usually takes a few seconds.'**
  String get searchDriverWaitHint;

  /// App bar title on the driver assigned screen
  ///
  /// In en, this message translates to:
  /// **'Driver assigned'**
  String get driverAssignedTitle;

  /// Spoken announcement when a driver is assigned
  ///
  /// In en, this message translates to:
  /// **'Driver {name} has been assigned. Arriving in {minutes} minutes.'**
  String driverAssignedSpoken(String name, int minutes);

  /// Shown arrival time on the driver assigned screen
  ///
  /// In en, this message translates to:
  /// **'Arriving in {minutes} minutes'**
  String driverAssignedArrival(int minutes);

  /// Call button label
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get driverAssignedCall;

  /// Chat button label
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get driverAssignedChat;

  /// Snackbar shown when Call is tapped in this demo phase
  ///
  /// In en, this message translates to:
  /// **'Demo mode: calling is not connected yet.'**
  String get driverAssignedCallDemoNotice;

  /// Snackbar shown when Chat is tapped in this demo phase
  ///
  /// In en, this message translates to:
  /// **'Demo mode: chat is not connected yet.'**
  String get driverAssignedChatDemoNotice;

  /// Cancel ride button label
  ///
  /// In en, this message translates to:
  /// **'Cancel ride'**
  String get driverAssignedCancelRide;

  /// Title of the cancel-ride confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel this ride?'**
  String get driverAssignedCancelConfirmTitle;

  /// Body of the cancel-ride confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Your driver will be notified and this ride will be cancelled.'**
  String get driverAssignedCancelConfirmBody;

  /// Spoken message after a ride is cancelled
  ///
  /// In en, this message translates to:
  /// **'Your ride has been cancelled.'**
  String get driverAssignedCancelledSpoken;

  /// Section title for ride management actions
  ///
  /// In en, this message translates to:
  /// **'Manage this ride'**
  String get driverAssignedManageSection;

  /// Edit ride list item
  ///
  /// In en, this message translates to:
  /// **'Edit ride'**
  String get driverAssignedEditRide;

  /// Change vehicle list item
  ///
  /// In en, this message translates to:
  /// **'Change vehicle'**
  String get driverAssignedChangeVehicle;

  /// Rebook ride list item
  ///
  /// In en, this message translates to:
  /// **'Rebook ride'**
  String get driverAssignedRebookRide;

  /// App bar title on the emergency SOS screen
  ///
  /// In en, this message translates to:
  /// **'Emergency SOS'**
  String get sosTitle;

  /// Spoken/shown instruction on the SOS screen
  ///
  /// In en, this message translates to:
  /// **'Tap the large red button to alert your emergency contacts and BlindRide support.'**
  String get sosSubtitle;

  /// Accessibility label for the SOS button
  ///
  /// In en, this message translates to:
  /// **'Send emergency alert'**
  String get sosButtonLabel;

  /// Spoken confirmation after sending an SOS alert
  ///
  /// In en, this message translates to:
  /// **'Emergency alert sent. Help is on the way.'**
  String get sosConfirmSpoken;

  /// Cancel button label on the SOS screen
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sosCancel;

  /// App bar title on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Section title for the language switcher
  ///
  /// In en, this message translates to:
  /// **'Language / மொழி'**
  String get settingsLanguageSection;

  /// Label for the high contrast toggle
  ///
  /// In en, this message translates to:
  /// **'High contrast mode'**
  String get settingsHighContrast;

  /// Label for the replay instructions list item
  ///
  /// In en, this message translates to:
  /// **'Replay app instructions'**
  String get settingsReplayInstructions;

  /// Full spoken instructions replayed from Speak Instructions or Settings
  ///
  /// In en, this message translates to:
  /// **'BlindRide lets you book a ride, view your rides, send an emergency alert, and change settings, all from the home screen. Tap any card to hear it and open it.'**
  String get settingsReplayFullSpoken;

  /// Generic retry button label
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// Generic cancel button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Generic loading message
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// Generic label for a button that replays a spoken instruction
  ///
  /// In en, this message translates to:
  /// **'Replay instructions'**
  String get commonReplayInstructions;

  /// Message shown when Firebase environment variables are missing
  ///
  /// In en, this message translates to:
  /// **'Firebase is not configured yet. Add your project keys via --dart-define to enable live data.'**
  String get firebaseNotConfigured;

  /// Button that opens the Phase 4 live tracking screen
  ///
  /// In en, this message translates to:
  /// **'Track ride live'**
  String get driverAssignedTrackRide;

  /// Live Tracking screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Track Your Ride'**
  String get liveTrackingTitle;

  /// Label for route distance
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get liveTrackingDistance;

  /// Label for route duration
  ///
  /// In en, this message translates to:
  /// **'Estimated time'**
  String get liveTrackingEta;

  /// Label for current traffic level
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get liveTrackingTraffic;

  /// Label for the traffic surcharge amount
  ///
  /// In en, this message translates to:
  /// **'Traffic surcharge'**
  String get liveTrackingSurcharge;

  /// Label for the fare recalculated after a traffic change
  ///
  /// In en, this message translates to:
  /// **'Updated fare'**
  String get liveTrackingUpdatedFare;

  /// Live ETA countdown shown while the driver is approaching pickup
  ///
  /// In en, this message translates to:
  /// **'Driver arriving in {minutes} minutes'**
  String liveTrackingDriverEtaMinutes(int minutes);

  /// Button to call the driver from the tracking screen
  ///
  /// In en, this message translates to:
  /// **'Call driver'**
  String get liveTrackingCall;

  /// Button to open the chat screen
  ///
  /// In en, this message translates to:
  /// **'Chat with driver'**
  String get liveTrackingChat;

  /// Button to open the SOS screen from the tracking screen
  ///
  /// In en, this message translates to:
  /// **'Emergency SOS'**
  String get liveTrackingSos;

  /// Button to open the family tracking screen
  ///
  /// In en, this message translates to:
  /// **'Family tracking'**
  String get liveTrackingFamilyTracking;

  /// Heading shown once a demo ride reaches Ride Completed
  ///
  /// In en, this message translates to:
  /// **'You\'ve arrived!'**
  String get liveTrackingCompletedTitle;

  /// Body text shown once a demo ride reaches Ride Completed
  ///
  /// In en, this message translates to:
  /// **'Thanks for riding with BlindRide. Have a safe day.'**
  String get liveTrackingCompletedBody;

  /// Button on the ride-completed panel that returns to Home
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get liveTrackingBackHome;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Looking for a driver'**
  String get rideStateDriverSearching;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Driver assigned'**
  String get rideStateDriverAssigned;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Driver is on the way'**
  String get rideStateDriverArriving;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Driver has arrived'**
  String get rideStateDriverArrived;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Ride started'**
  String get rideStateRideStarted;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Ride in progress'**
  String get rideStateRideInProgress;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Near destination'**
  String get rideStateNearDestination;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Ride completed'**
  String get rideStateRideCompleted;

  /// Ride state label
  ///
  /// In en, this message translates to:
  /// **'Ride cancelled'**
  String get rideStateRideCancelled;

  /// Spoken alert when the driver is close to pickup
  ///
  /// In en, this message translates to:
  /// **'Your driver is 3 minutes away.'**
  String get voiceDriverClose;

  /// Spoken alert when the driver reaches pickup
  ///
  /// In en, this message translates to:
  /// **'Your driver has arrived.'**
  String get voiceDriverArrived;

  /// Spoken alert when the ride begins
  ///
  /// In en, this message translates to:
  /// **'Your ride has started.'**
  String get voiceRideStarted;

  /// Spoken alert at the midpoint of the ride
  ///
  /// In en, this message translates to:
  /// **'You are halfway to your destination.'**
  String get voiceHalfway;

  /// Spoken alert approaching the destination
  ///
  /// In en, this message translates to:
  /// **'You are near your destination.'**
  String get voiceNearDestination;

  /// Spoken alert when the ride ends
  ///
  /// In en, this message translates to:
  /// **'You have reached your destination.'**
  String get voiceRideCompleted;

  /// Confirmation dialog title before sending SOS
  ///
  /// In en, this message translates to:
  /// **'Send emergency alert?'**
  String get sosConfirmTitle;

  /// Confirmation dialog body before sending SOS
  ///
  /// In en, this message translates to:
  /// **'This will notify your emergency contact and share your location. Only confirm if you need help.'**
  String get sosConfirmBody;

  /// Confirm button label in the SOS confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Yes, send SOS'**
  String get sosConfirmYes;

  /// Spoken and visual confirmation once SOS has been sent
  ///
  /// In en, this message translates to:
  /// **'SOS alert sent to your emergency contact.'**
  String get sosSentSnackbar;

  /// Section heading for the emergency contact list
  ///
  /// In en, this message translates to:
  /// **'Emergency contacts'**
  String get sosContactsSection;

  /// Button to call an emergency contact
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get sosCallContact;

  /// Button to share the rider's current location
  ///
  /// In en, this message translates to:
  /// **'Share my location'**
  String get sosShareLocation;

  /// Notice shown after the location text is copied to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Location copied. Share it with someone you trust.'**
  String get sosLocationCopied;

  /// Button to share pickup, destination and driver details
  ///
  /// In en, this message translates to:
  /// **'Share ride details'**
  String get sosShareRideDetails;

  /// Notice shown after ride details are copied to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Ride details copied to clipboard.'**
  String get sosRideDetailsCopied;

  /// Shown when Share ride details is tapped with no active ride
  ///
  /// In en, this message translates to:
  /// **'You have no active ride to share right now.'**
  String get sosNoActiveRide;

  /// Button linking to the family tracking screen from SOS
  ///
  /// In en, this message translates to:
  /// **'Open family tracking'**
  String get sosOpenFamilyTracking;

  /// Clarifies that SOS actions are simulated in this build
  ///
  /// In en, this message translates to:
  /// **'Demo mode: no real call or message was sent.'**
  String get sosDemoNotice;

  /// Family Tracking screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Family Tracking'**
  String get familyTrackingTitle;

  /// Family Tracking screen intro text
  ///
  /// In en, this message translates to:
  /// **'Share this view with a family member so they can follow your ride.'**
  String get familyTrackingSubtitle;

  /// Label for the rider's current location row
  ///
  /// In en, this message translates to:
  /// **'Rider location'**
  String get familyTrackingRiderLocation;

  /// Label for the driver details row
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get familyTrackingDriverSection;

  /// Label for the current ride status row
  ///
  /// In en, this message translates to:
  /// **'Ride status'**
  String get familyTrackingStatus;

  /// Label for the last-updated timestamp row
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get familyTrackingLastUpdated;

  /// Empty state shown when there is no active ride to track
  ///
  /// In en, this message translates to:
  /// **'No active ride right now. Once you book a ride, it will appear here.'**
  String get familyTrackingNoRide;

  /// Button that copies a demo family-tracking link
  ///
  /// In en, this message translates to:
  /// **'Copy share link'**
  String get familyTrackingShareLink;

  /// Notice shown after the family tracking link is copied
  ///
  /// In en, this message translates to:
  /// **'Share link copied to clipboard.'**
  String get familyTrackingLinkCopied;

  /// Chat screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Chat with driver'**
  String get chatTitle;

  /// Shown in the chat screen when there is no active driver
  ///
  /// In en, this message translates to:
  /// **'No driver assigned yet.'**
  String get chatNoDriver;

  /// Quick reply message
  ///
  /// In en, this message translates to:
  /// **'I am waiting at the pickup point'**
  String get chatQuickWaiting;

  /// Quick reply message
  ///
  /// In en, this message translates to:
  /// **'Please call me'**
  String get chatQuickCallMe;

  /// Quick reply message
  ///
  /// In en, this message translates to:
  /// **'I need accessibility assistance'**
  String get chatQuickAccessibility;

  /// Quick reply message
  ///
  /// In en, this message translates to:
  /// **'I cannot find the vehicle'**
  String get chatQuickCannotFind;

  /// Hint text for the chat text field
  ///
  /// In en, this message translates to:
  /// **'Type a message'**
  String get chatInputHint;

  /// Send button label
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// Spoken confirmation after sending a chat message
  ///
  /// In en, this message translates to:
  /// **'Message sent.'**
  String get chatMessageSentSpoken;

  /// Shown when the rider declines the location permission prompt
  ///
  /// In en, this message translates to:
  /// **'Location permission denied. You can enter your pickup manually.'**
  String get locationPermissionDenied;

  /// Shown when location permission is permanently denied
  ///
  /// In en, this message translates to:
  /// **'Location permission is permanently denied. Please enable it from system settings.'**
  String get locationPermissionDeniedForever;

  /// Shown when device location services are disabled
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off. Please enable GPS.'**
  String get locationServiceDisabled;

  /// Shown when a GPS lookup times out
  ///
  /// In en, this message translates to:
  /// **'Could not get your location in time. Using an approximate location instead.'**
  String get locationTimeout;

  /// Button offered alongside location errors
  ///
  /// In en, this message translates to:
  /// **'Enter pickup manually'**
  String get locationManualPickup;

  /// Loading message while GPS is being read
  ///
  /// In en, this message translates to:
  /// **'Getting your live location...'**
  String get locationFetching;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
