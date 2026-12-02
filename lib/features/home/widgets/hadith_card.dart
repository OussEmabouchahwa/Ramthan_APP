import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import '../../hadith/data/hadith_models.dart';

/// "حديث اليوم" card. Tap → open the hadith books.
class HadithCard extends StatelessWidget {
  const HadithCard({super.key, required this.hadith, this.onTap});

  final Hadith hadith;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return AppCard(
      onTap: onTap,
      color: c.accentSubtle,
      borderColor: Colors.transparent,
      radius: AppRadius.xl,
      padding: const EdgeInsets.all(AppSpace.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.md,
        children: [
          Row(
            spacing: AppSpace.xs,
            children: [
              AppIcon(
                AppIcons.hadith,
                size: AppIconSize.sm,
                color: c.textAccent,
              ),
              Expanded(
                child: Text(
                  HomeStrings.hadithOfTheDay,
                  style: AppTextStyles.label.copyWith(color: c.textAccent),
                ),
              ),
              AppIcon(AppIcons.chevronLeft, color: c.textAccent),
            ],
          ),
          Text(
            '«${hadith.text}»',
            style: AppTextStyles.sacredBody,
            maxLines: 8,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            hadith.source,
            style: AppTextStyles.caption.copyWith(color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}
