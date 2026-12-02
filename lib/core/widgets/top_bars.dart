import 'package:flutter/material.dart';

import '../theme/app_icons.dart';
import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'circle_icon_button.dart';

/// Big page title used by the main tabs ("TopBar/Type=Large").
/// Title + subtitle on the right, optional round button on the left.
class LargeTopBar extends StatelessWidget {
  const LargeTopBar({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
  });

  final String title;
  final String? subtitle;

  /// Usually a [CircleIconButton].
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.sm, bottom: AppSpace.md),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpace.xxs,
              children: [
                Text(title, style: AppTextStyles.h1),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: AppTextStyles.caption.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          ?action, // `?` = only added when it is not null
        ],
      ),
    );
  }
}

/// Small centered title with a back arrow ("TopBar/Type=Compact").
/// Used by the inner pages (qibla, athkar session, reader).
class CompactTopBar extends StatelessWidget {
  const CompactTopBar({super.key, required this.title, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Row(
        spacing: AppSpace.sm,
        children: [
          // In Arabic the "back" arrow points to the right.
          CircleIconButton(
            icon: AppIcons.chevronRight,
            style: CircleIconButtonStyle.ghost,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.h2,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Keep the title centered even when there is no action.
          action ?? const SizedBox(width: AppHeights.iconButton),
        ],
      ),
    );
  }
}
