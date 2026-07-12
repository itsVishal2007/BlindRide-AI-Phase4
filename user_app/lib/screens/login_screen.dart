import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../l10n/generated/app_localizations.dart';
import '../routes/app_router.dart';
import '../services/auth_service.dart';
import '../services/tts_service.dart';

/// Voice-first, phone-number login screen. Riders can either speak their
/// phone number using the large microphone button or type it manually;
/// both paths validate against Indian mobile numbers before continuing to
/// the OTP screen.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final stt.SpeechToText _speech = stt.SpeechToText();

  bool _isSubmitting = false;
  bool _isListening = false;
  bool _speechAvailable = false;
  String? _micError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announceScreen());
    _initSpeech();
  }

  Future<void> _announceScreen() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.authVoicePrompt,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  Future<void> _initSpeech() async {
    final bool available = await _speech.initialize(
      onStatus: (status) {
        if (status == 'notListening' || status == 'done') {
          if (mounted) setState(() => _isListening = false);
        }
      },
      onError: (error) {
        if (mounted) {
          setState(() {
            _isListening = false;
            _micError = error.errorMsg;
          });
        }
      },
    );
    if (mounted) setState(() => _speechAvailable = available);
  }

  Future<void> _toggleListening() async {
    if (!_speechAvailable) {
      final l10n = AppLocalizations.of(context)!;
      await TtsService.instance.speak(
        l10n.authMicUnavailable,
        languageCode: Localizations.localeOf(context).languageCode,
      );
      return;
    }

    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }

    setState(() {
      _isListening = true;
      _micError = null;
    });

    final String languageCode = Localizations.localeOf(context).languageCode;
    await _speech.listen(
      localeId: languageCode == 'ta' ? 'ta_IN' : 'en_IN',
      onResult: (result) {
        setState(() {
          _phoneController.text =
              result.recognizedWords.replaceAll(RegExp(r'[^0-9]'), '');
        });
      },
    );
  }

  Future<void> _handleContinue() async {
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final PhoneValidationResult validation =
        AuthService.instance.validateIndianMobile(_phoneController.text);
    if (!validation.isValid || validation.normalized == null) {
      await TtsService.instance.speak(
        l10n.authPhoneInvalid,
        languageCode: Localizations.localeOf(context).languageCode,
      );
      return;
    }

    setState(() => _isSubmitting = true);
    await AuthService.instance.sendOtp(validation.normalized!);
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    context.push(AppRoutes.otp, extra: validation.normalized!);
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    _speech.stop();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimens.space24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.authLoginTitle,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppDimens.space8),
                    Text(
                      l10n.authLoginSubtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppDimens.space32),
                    Center(
                      child: Semantics(
                        button: true,
                        label: _isListening
                            ? l10n.authMicListening
                            : l10n.authMicIdle,
                        child: GestureDetector(
                          onTap: _toggleListening,
                          child: CircleAvatar(
                            radius: 44,
                            backgroundColor: _isListening
                                ? AppColors.secondary
                                : AppColors.primary,
                            child: Icon(
                              _isListening ? Icons.mic : Icons.mic_none,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppDimens.space8),
                    Text(
                      _isListening ? l10n.authMicListening : l10n.authMicIdle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (_micError != null) ...[
                      const SizedBox(height: AppDimens.space8),
                      Text(
                        _micError!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.error,
                            ),
                      ),
                    ],
                    const SizedBox(height: AppDimens.space24),
                    AppTextField(
                      label: l10n.authPhoneLabel,
                      controller: _phoneController,
                      hintText: '98765 43210',
                      keyboardType: TextInputType.phone,
                      prefixIcon: Icons.phone_outlined,
                      autofillHints: const [AutofillHints.telephoneNumber],
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return l10n.authPhoneLabel;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppDimens.space24),
                    if (!EnvConfig.isFirebaseConfigured)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppDimens.space16),
                        child: Text(
                          l10n.firebaseNotConfigured,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.warning,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    PrimaryButton(
                      label: l10n.authContinue,
                      isLoading: _isSubmitting,
                      onPressed: _handleContinue,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
