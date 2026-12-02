import 'package:flutter/material.dart';

import '../theme/app_icons.dart';
import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'app_card.dart';
import 'circle_icon_button.dart';

/// "‹  title / subtitle  ›" — go to the previous / next item.
/// Used for the prayer day and for the hadith chapters.
///
///   SwitcherCard(
///     title: 'الثلاثاء 1 ديسمبر 2026',
///     subtitle: '10 جمادى الآخرة 1448',
///     onPrevious: () => …,
///     onNext: () => …,      // null = arrow disabled
///   )
class SwitcherCard extends StatelessWidget {
  const SwitcherCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onPrevious,
    required this.onNext,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    Widget arrow(String icon, VoidCallback? onTap) => Opacity(
      opacity: onTap == null ? 0.3 : 1,
      child: CircleIconButton(
        icon: icon,
        style: CircleIconButtonStyle.ghost,
        onPressed: onTap,
      ),
    );

    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.sm,
        vertical: AppSpace.md - 1,
      ),
      child: Row(
        children: [
          // Right arrow = previous (Arabic reading direction).
          arrow(AppIcons.chevronRight, onPrevious),
          Expanded(
            child: Column(
              children: [
                Text(title, style: AppTextStyles.bodyStrong),
                Text(
                  subtitle,
                  style: AppTextStyles.caption.copyWith(color: c.textSecondary),
                ),
              ],
            ),
          ),
          arrow(AppIcons.chevronLeft, onNext),
        ],
      ),
    );
  }
}
