import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_icons.dart';
import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'app_card.dart';
import 'app_progress_bar.dart';
import 'icon_box.dart';
import 'status_marks.dart';

/// "تابع من حيث توقفت" card: the story the user is reading + its progress.
/// Shown on the home page and on the stories page.
class ContinueCard extends StatelessWidget {
  const ContinueCard({
    super.key,
    required this.title,
    required this.progress,
    this.onTap,
  });

  final String title;

  /// From 0.0 to 1.0.
  final double progress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final percent = (progress * 100).round();

    return AppCard(
      onTap: onTap,
      child: Row(
        spacing: AppSpace.lg,
        children: [
          const IconBox(
            icon: AppIcons.book,
            tone: IconBoxTone.accent,
            size: 56,
            iconSize: AppIconSize.xl,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpace.xs,
              children: [
                Text(
                  AppStrings.continueReading,
                  style: AppTextStyles.labelSmall.copyWith(color: c.textAccent),
                ),
                Text(title, style: AppTextStyles.bodyStrong),
                Row(
                  spacing: AppSpace.sm,
                  children: [
                    Flexible(child: AppProgressBar(value: progress)),
                    Text(
                      '$percent%',
                      style: AppTextStyles.caption.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const ChevronMark(),
        ],
      ),
    );
  }
}
