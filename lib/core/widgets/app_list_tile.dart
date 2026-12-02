import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'app_card.dart';

/// A card row: [leading] (right side) + title/subtitle + [trailing] (left side).
/// Used by the athkar categories and the prophets stories lists.
///
///   AppListTile(
///     leading: IconBox(icon: AppIcons.sun),
///     title: 'أذكار الصباح',
///     subtitle: 'تُقرأ بعد صلاة الفجر',
///     trailing: const DoneMark(),
///   )
class AppListTile extends StatelessWidget {
  const AppListTile({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.md,
      ),
      child: Row(
        spacing: AppSpace.md,
        children: [
          leading,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpace.xxs,
              children: [
                Text(title, style: AppTextStyles.bodyStrong),
                Text(
                  subtitle,
                  style: AppTextStyles.caption.copyWith(color: c.textSecondary),
                ),
              ],
            ),
          ),
          ?trailing, // `?` = only added when it is not null
        ],
      ),
    );
  }
}
