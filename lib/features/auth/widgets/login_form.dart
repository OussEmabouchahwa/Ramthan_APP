import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';

/// Email + password + the three buttons.
/// The page decides what each button does (callbacks).
class LoginForm extends StatefulWidget {
  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.onLogin,
    required this.onCreateAccount,
    required this.onGuest,
    required this.onForgotPassword,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onLogin;
  final VoidCallback onCreateAccount;
  final VoidCallback onGuest;
  final VoidCallback onForgotPassword;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _hidePassword = true;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LoginStrings.title,
          style: AppTextStyles.titleLarge.copyWith(fontSize: 26, color: c.ink),
        ),
        const SizedBox(height: AppSpace.xs),
        Text(
          LoginStrings.subtitle,
          style: AppTextStyles.body.copyWith(color: c.ink2),
        ),
        const SizedBox(height: AppSpace.xl),
        TextField(
          controller: widget.emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          decoration: const InputDecoration(
            labelText: LoginStrings.emailLabel,
            hintText: LoginStrings.emailHint,
            suffixIcon: Icon(AppIcons.mail),
          ),
        ),
        const SizedBox(height: AppSpace.xl),
        TextField(
          controller: widget.passwordController,
          obscureText: _hidePassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          onSubmitted: (_) => widget.onLogin(),
          decoration: InputDecoration(
            labelText: LoginStrings.passwordLabel,
            suffixIcon: IconButton(
              tooltip: LoginStrings.showPassword,
              icon: Icon(_hidePassword ? AppIcons.eye : AppIcons.eyeOff),
              onPressed: () => setState(() => _hidePassword = !_hidePassword),
            ),
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: widget.onForgotPassword,
            child: const Text(LoginStrings.forgotPassword),
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        FilledButton(
          onPressed: widget.onLogin,
          child: const Text(LoginStrings.login),
        ),
        const SizedBox(height: AppSpace.md),
        OutlinedButton(
          onPressed: widget.onCreateAccount,
          child: const Text(LoginStrings.createAccount),
        ),
        const SizedBox(height: AppSpace.sm),
        TextButton(
          onPressed: widget.onGuest,
          child: const Text(LoginStrings.continueAsGuest),
        ),
      ],
    );
  }
}
