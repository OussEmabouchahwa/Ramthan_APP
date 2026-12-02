import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../data/hadith_models.dart';

/// Card with one hadith: "حديث رقم 12" + the text.
class HadithTextCard extends StatelessWidget {
  const HadithTextCard({super.key, required this.hadith, this.textScale = 1});

  final Hadith hadith;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final sacred = AppTextStyles.sacredBody;

    return AppCard(
      radius: AppRadius.xl,
      padding: const EdgeInsets.all(AppSpace.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpace.sm,
        children: [
          Text(
            HadithStrings.number(hadith.number),
            style: AppTextStyles.label.copyWith(color: c.textAccent),
          ),
          Text(
            hadith.text,
            style: sacred.copyWith(fontSize: sacred.fontSize! * textScale),
          ),
        ],
      ),
    );
  }
}
