import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../routes/app_router.dart';

/// Email/password login screen for administrators. Firebase Auth wiring
/// is completed in a later phase; Phase 1 provides the full form UI,
/// validation, and navigation to the dashboard shell.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSubmitting = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    context.go(AppRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimens.space24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppDimens.space32),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(
                        Icons.admin_panel_settings,
                        size: 48,
                        color: AppColors.roleAdmin,
                      ),
                      const SizedBox(height: AppDimens.space16),
                      Text(
                        l10n.loginTitle,
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppDimens.space8),
                      Text(
                        l10n.loginSubtitle,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppDimens.space32),
                      AppTextField(
                        label: l10n.loginEmailLabel,
                        controller: _emailController,
                        hintText: 'admin@blindride.ai',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.email_outlined,
                        autofillHints: const [AutofillHints.email],
                        validator: (value) {
                          if (value == null || !value.contains('@')) {
                            return l10n.loginEmailLabel;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppDimens.space16),
                      AppTextField(
                        label: l10n.loginPasswordLabel,
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        prefixIcon: Icons.lock_outline,
                        autofillHints: const [AutofillHints.password],
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return l10n.loginPasswordLabel;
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
                        label: l10n.loginButton,
                        isLoading: _isSubmitting,
                        onPressed: _handleSignIn,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
