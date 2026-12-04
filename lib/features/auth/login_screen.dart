import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/messages.dart';
import '../../core/utils/screen_size.dart';
import '../../core/widgets/async_view.dart';
import 'widgets/login_form.dart';
import 'widgets/login_hero.dart';

/// 01 · تسجيل الدخول
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  /// Runs [action] with a spinner, shows its error, opens the app on success.
  Future<void> _submit(
    Future<void> Function() action, {
    bool openApp = true,
    String? successMessage,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      if (openApp) await progressRepository.downloadFromCloud();
      if (!mounted) return;
      if (successMessage != null) showMessage(context, successMessage);
      // Clear the stack: initialRoute '/login' also built '/' under it.
      if (openApp) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.main,
          (_) => false,
        );
      }
    } catch (error) {
      if (mounted) showMessage(context, error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final form = _busy
        ? const LoadingIndicator()
        : LoginForm(
            emailController: _email,
            passwordController: _password,
            onLogin: () => _submit(
              () => authRepository.signIn(_email.text, _password.text),
            ),
            onCreateAccount: () => _submit(
              () => authRepository.signUp(_email.text, _password.text),
            ),
            onGuest: () => _submit(authRepository.continueAsGuest),
            onForgotPassword: () => _submit(
              () => authRepository.resetPassword(_email.text),
              openApp: false,
              successMessage: AuthStrings.resetSent,
            ),
          );

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          // The guest note sits at the bottom when the page is not full.
          builder: (context, box) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: ScreenSize.maxContentWidth,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpace.xxl,
                      AppSpace.huge,
                      AppSpace.xxl,
                      AppSpace.xxl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const LoginHero(),
                        const SizedBox(height: AppSpace.huge),
                        form,
                        const SizedBox(height: AppSpace.huge),
                        Text(
                          LoginStrings.guestNote,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.caption.copyWith(color: c.ink3),
                        ),
                      ],
                    ),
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
