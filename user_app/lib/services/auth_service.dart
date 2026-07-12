import 'package:blindride_shared/blindride_shared.dart';

/// Result of a phone-number validation check.
class PhoneValidationResult {
  const PhoneValidationResult({required this.isValid, this.normalized});

  final bool isValid;

  /// The phone number normalised to a plain 10-digit Indian mobile number
  /// (no country code, no spaces), e.g. `9876543210`. Only set when
  /// [isValid] is true.
  final String? normalized;
}

/// Handles phone-number validation and OTP verification for the login
/// flow.
///
/// Phase 2 ships a DEMO MODE implementation (fixed OTP `123456`) so the
/// full login → OTP → home journey can be tried end-to-end before a
/// Firebase project is configured. Once `EnvConfig.isFirebaseConfigured`
/// is true, [sendOtp] and [verifyOtp] are the only two methods that need
/// their bodies replaced with `firebase_auth`'s
/// `verifyPhoneNumber` / `PhoneAuthCredential` calls — every screen that
/// calls this service stays unchanged.
class AuthService {
  AuthService._internal();

  static final AuthService instance = AuthService._internal();

  /// Fixed OTP accepted in demo mode (no real SMS is sent).
  static const String demoOtp = '123456';

  static final RegExp _indianMobileRegExp = RegExp(r'^[6-9]\d{9}$');

  /// Validates and normalises an Indian mobile number. Accepts input with
  /// or without a leading `+91`/`91`, and with spaces removed.
  PhoneValidationResult validateIndianMobile(String rawInput) {
    final String digitsOnly = rawInput.replaceAll(RegExp(r'[^0-9]'), '');

    String candidate = digitsOnly;
    if (candidate.length == 12 && candidate.startsWith('91')) {
      candidate = candidate.substring(2);
    } else if (candidate.length == 11 && candidate.startsWith('0')) {
      candidate = candidate.substring(1);
    }

    if (_indianMobileRegExp.hasMatch(candidate)) {
      return PhoneValidationResult(isValid: true, normalized: candidate);
    }
    return const PhoneValidationResult(isValid: false);
  }

  /// Starts the OTP flow for [phoneNumber] (already normalised to 10
  /// digits). In demo mode this simply "sends" the fixed [demoOtp] with a
  /// short simulated network delay; once Firebase is configured this is
  /// replaced with `FirebaseAuth.instance.verifyPhoneNumber(...)`.
  Future<void> sendOtp(String phoneNumber) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    // TODO(firebase): call FirebaseAuth.instance.verifyPhoneNumber when
    // EnvConfig.isFirebaseConfigured is true, storing the verificationId
    // instead of relying on demoOtp below.
  }

  /// Verifies [enteredOtp] for [phoneNumber]. Returns true on success.
  Future<bool> verifyOtp({
    required String phoneNumber,
    required String enteredOtp,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!EnvConfig.isFirebaseConfigured) {
      return enteredOtp == demoOtp;
    }
    // TODO(firebase): exchange enteredOtp for a PhoneAuthCredential using
    // the verificationId captured in sendOtp, then
    // FirebaseAuth.instance.signInWithCredential(credential).
    return enteredOtp == demoOtp;
  }
}
