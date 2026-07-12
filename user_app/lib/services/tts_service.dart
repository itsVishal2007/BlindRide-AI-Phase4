import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Thin wrapper around `flutter_tts` used across every voice-guided screen
/// in user_app. Centralising it here means every screen speaks with the
/// same rate/pitch, the same Tamil/English voice-selection logic, and the
/// same "unsupported voice" fallback, instead of each screen configuring
/// `FlutterTts` from scratch.
///
/// Usage:
/// ```dart
/// await TtsService.instance.speak('Welcome to BlindRide', languageCode: 'en');
/// // ...
/// await TtsService.instance.stop(); // call from dispose()
/// ```
class TtsService {
  TtsService._internal();

  static final TtsService instance = TtsService._internal();

  final FlutterTts _tts = FlutterTts();
  bool _configured = false;
  String? _lastLanguageCode;

  /// Maps BlindRide's two supported app locales to the BCP-47 voice codes
  /// most Android/iOS/Chrome TTS engines ship by default.
  static const Map<String, String> _voiceForLanguage = {
    'ta': 'ta-IN',
    'en': 'en-IN',
  };

  static const String _fallbackVoice = 'en-US';

  Future<void> _configureOnce() async {
    if (_configured) return;
    _configured = true;
    await _tts.setSpeechRate(0.46); // slightly slower for clarity
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
  }

  /// Speaks [text] using the voice for [languageCode] ('en' or 'ta').
  ///
  /// If the requested voice is not installed on the device/browser, this
  /// falls back to `en-US` rather than throwing, so a missing Tamil voice
  /// pack never crashes the app — it just speaks in English instead.
  Future<void> speak(String text, {String languageCode = 'en'}) async {
    if (text.trim().isEmpty) return;
    await _configureOnce();

    final String requestedVoice =
        _voiceForLanguage[languageCode] ?? _fallbackVoice;

    if (_lastLanguageCode != requestedVoice) {
      final String voiceToUse = await _resolveAvailableVoice(requestedVoice);
      try {
        await _tts.setLanguage(voiceToUse);
        _lastLanguageCode = requestedVoice;
      } catch (_) {
        // Some web/desktop TTS engines throw instead of returning false
        // from isLanguageAvailable. Fall back silently either way.
        await _tts.setLanguage(_fallbackVoice);
        _lastLanguageCode = _fallbackVoice;
      }
    }

    try {
      await _tts.stop();
      await _tts.speak(text);
    } on Object catch (error) {
      debugPrint('TtsService: speak failed, ignoring ($error)');
    }
  }

  Future<String> _resolveAvailableVoice(String requestedVoice) async {
    try {
      final bool? available = await _tts.isLanguageAvailable(requestedVoice);
      if (available == true) return requestedVoice;
    } on Object catch (_) {
      // isLanguageAvailable isn't implemented on every platform (e.g. some
      // web browsers) — treat that as "unknown" and try the voice anyway
      // before falling back.
      return requestedVoice;
    }
    return _fallbackVoice;
  }

  /// Stops any speech currently in progress. Every screen that uses TTS
  /// calls this from `dispose()` so navigating away never leaves a stray
  /// voice prompt talking over the next screen.
  Future<void> stop() async {
    try {
      await _tts.stop();
    } on Object catch (_) {
      // No-op: stopping a TTS engine that already isn't speaking should
      // never surface an error to the user.
    }
  }
}
