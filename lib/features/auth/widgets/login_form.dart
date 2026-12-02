import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

/// Email + password + the three buttons.
/// The page decides what each button does (callbacks).
class LoginForm extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final c = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.lg,
      children: [
        // Title
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpace.xs,
          children: [
            Text(LoginStrings.title, style: AppTextStyles.h1),
            Text(
              LoginStrings.subtitle,
              style: AppTextStyles.body.copyWith(color: c.textSecondary),
            ),
          ],
        ),

        // Fields
        AppTextField(
          label: LoginStrings.emailLabel,
          icon: AppIcons.mail,
          hint: LoginStrings.emailHint,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        AppTextField(
          label: LoginStrings.passwordLabel,
          icon: AppIcons.lock,
          hint: '••••••••',
          controller: passwordController,
          obscureText: true,
          textInputAction: TextInputAction.done,
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: GestureDetector(
            onTap: onForgotPassword,
            child: Text(
              LoginStrings.forgotPassword,
              style: AppTextStyles.label.copyWith(color: c.textBrand),
            ),
          ),
        ),

        // Buttons
        Column(
          spacing: AppSpace.md,
          children: [
            AppButton(label: LoginStrings.login, onPressed: onLogin),
            AppButton(
              label: LoginStrings.createAccount,
              variant: AppButtonVariant.secondary,
              onPressed: onCreateAccount,
            ),
            AppButton(
              label: LoginStrings.continueAsGuest,
              variant: AppButtonVariant.ghost,
              size: AppButtonSize.medium,
              expand: false,
              onPressed: onGuest,
            ),
          ],
        ),
      ],
    );
  }
}
