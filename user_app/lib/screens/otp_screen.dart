import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../routes/app_router.dart';
import '../services/auth_service.dart';
import '../services/tts_service.dart';

/// OTP verification screen. Shows 6 individual, large, auto-advancing
/// digit boxes. When Firebase Phone Auth hasn't been configured yet
/// (`EnvConfig.isFirebaseConfigured == false`), the app runs in DEMO MODE
/// and accepts the fixed code `123456` (see [AuthService.demoOtp]).
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.phoneNumber});

  /// The normalised 10-digit phone number the OTP was "sent" to.
  final String phoneNumber;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _otpLength = 6;

  final List<TextEditingController> _controllers = List.generate(
    _otpLength,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    _otpLength,
    (_) => FocusNode(),
  );

  bool _isVerifying = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announceScreen());
  }

  Future<void> _announceScreen() async {
    final String languageCode =
        Localizations.localeOf(context).languageCode;
    await TtsService.instance.speak(
      languageCode == 'ta'
          ? 'ஆறு இலக்க கடவுச்சொல்லை உள்ளிடவும். டெமோ கடவுச்சொல் 123456.'
          : 'Please enter the 6 digit code sent to your phone. '
              'Demo code is 1 2 3 4 5 6.',
      languageCode: languageCode,
    );
  }

  String get _enteredOtp =>
      _controllers.map((controller) => controller.text).join();

  void _onDigitChanged(int index, String value) {
    if (value.length > 1) {
      // Handle paste of the full code into a single box.
      final String digits = value.replaceAll(RegExp(r'\D'), '');
      for (var i = 0; i < digits.length && index + i < _otpLength; i++) {
        _controllers[index + i].text = digits[i];
      }
      final int nextIndex =
          (index + digits.length).clamp(0, _otpLength - 1);
      _focusNodes[nextIndex].requestFocus();
      return;
    }

    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    if (_enteredOtp.length == _otpLength) {
      _verify();
    }
  }

  Future<void> _verify() async {
    final l10n = AppLocalizations.of(context)!;
    final String otp = _enteredOtp;
    if (otp.length != _otpLength) {
      setState(() => _errorText = l10n.otpIncomplete);
      return;
    }

    setState(() {
      _isVerifying = true;
      _errorText = null;
    });

    final bool success = await AuthService.instance.verifyOtp(
      phoneNumber: widget.phoneNumber,
      enteredOtp: otp,
    );

    if (!mounted) return;
    setState(() => _isVerifying = false);

    if (success) {
      await TtsService.instance.speak(
        l10n.otpSuccessSpoken,
        languageCode: Localizations.localeOf(context).languageCode,
      );
      if (!mounted) return;
      context.go(AppRoutes.home);
    } else {
      setState(() => _errorText = l10n.otpIncorrect);
      await TtsService.instance.speak(
        l10n.otpIncorrect,
        languageCode: Localizations.localeOf(context).languageCode,
      );
      for (final controller in _controllers) {
        controller.clear();
      }
      _focusNodes.first.requestFocus();
    }
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.otpTitle)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimens.space24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.otpSubtitle(widget.phoneNumber),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (!EnvConfig.isFirebaseConfigured) ...[
                    const SizedBox(height: AppDimens.space12),
                    Text(
                      l10n.otpDemoModeNotice,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.warning,
                          ),
                    ),
                  ],
                  const SizedBox(height: AppDimens.space32),
                  Semantics(
                    label: l10n.otpBoxesSemanticLabel,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        _otpLength,
                        (index) => _OtpDigitBox(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          onChanged: (value) => _onDigitChanged(index, value),
                        ),
                      ),
                    ),
                  ),
                  if (_errorText != null) ...[
                    const SizedBox(height: AppDimens.space16),
                    Text(
                      _errorText!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.error,
                          ),
                    ),
                  ],
                  const SizedBox(height: AppDimens.space32),
                  PrimaryButton(
                    label: l10n.otpVerify,
                    isLoading: _isVerifying,
                    onPressed: _verify,
                  ),
                  const SizedBox(height: AppDimens.space16),
                  TextButton.icon(
                    onPressed: _announceScreen,
                    icon: const Icon(Icons.volume_up),
                    label: Text(l10n.commonReplayInstructions),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpDigitBox extends StatelessWidget {
  const _OtpDigitBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 60,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.bold),
        decoration: const InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
