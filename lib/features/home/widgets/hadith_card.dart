import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_page.dart';
import '../../hadith/data/hadith_models.dart';

/// "حديث اليوم": section title with "المزيد", the hadith in Amiri and
/// its source in gold. No card: the text sits on the page.
class HadithOfTheDay extends StatelessWidget {
  const HadithOfTheDay({super.key, required this.hadith, this.onMore});

  final Hadith hadith;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          HomeStrings.hadithOfTheDay,
          action: HomeStrings.more,
          onAction: onMore,
        ),
        Inset(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                '«${hadith.text}»',
                maxLines: 8,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.sacred.copyWith(
                  height: 1.75,
                  color: c.ink,
                ),
              ),
              Text(
                hadith.source,
                style: AppTextStyles.bodySmall.copyWith(color: c.goldText),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
