import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'app_icon.dart';

enum AppButtonVariant {
  /// Dark green, main action.
  primary,

  /// Light with border.
  secondary,

  /// Text only (green).
  ghost,
}

enum AppButtonSize { large, medium }

/// The button from the design system ("Button" in Figma).
///
///   AppButton(label: 'تسجيل الدخول', onPressed: _login)
///   AppButton(label: 'إعادة', icon: AppIcons.reset,
///             variant: AppButtonVariant.ghost, size: AppButtonSize.medium)
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.large,
    this.icon,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;

  /// Optional icon shown before the label (on the right in Arabic).
  final String? icon;

  /// true = takes the full width. Ghost buttons usually use false.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isLarge = size == AppButtonSize.large;

    // Colors for each variant.
    final (
      Color background,
      Color foreground,
      BorderSide border,
    ) = switch (variant) {
      AppButtonVariant.primary => (c.brand, c.textOnBrand, BorderSide.none),
      AppButtonVariant.secondary => (
        c.surface,
        c.textPrimary,
        BorderSide(color: c.borderDefault),
      ),
      AppButtonVariant.ghost => (
        Colors.transparent,
        c.textBrand,
        BorderSide.none,
      ),
    };

    final textStyle = (isLarge ? AppTextStyles.bodyStrong : AppTextStyles.label)
        .copyWith(color: foreground);

    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpace.sm,
      children: [
        if (icon != null)
          AppIcon(icon!, size: AppIconSize.sm, color: foreground),
        Text(label, style: textStyle),
      ],
    );

    return Material(
      color: background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: border,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: isLarge ? AppHeights.buttonLarge : AppHeights.buttonMedium,
          padding: EdgeInsets.symmetric(
            horizontal: isLarge ? AppSpace.xxl : AppSpace.lg,
          ),
          child: content,
        ),
      ),
    );
  }
}
