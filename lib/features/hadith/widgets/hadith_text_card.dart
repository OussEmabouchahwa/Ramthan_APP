import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../data/hadith_models.dart';

/// One hadith on a surface: "حديث رقم 12" in gold + the text in Amiri.
class HadithTextCard extends StatelessWidget {
  const HadithTextCard({super.key, required this.hadith, this.textScale = 1});

  final Hadith hadith;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final sacred = AppTextStyles.sacred;
    return Container(
      padding: const EdgeInsets.all(AppSpace.xl),
      decoration: BoxDecoration(
        color: c.s1,
        borderRadius: BorderRadius.circular(AppRadius.group),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpace.sm,
        children: [
          Text(
            HadithStrings.number(hadith.number),
            style: AppTextStyles.label.copyWith(color: c.goldText),
          ),
          Text(
            hadith.text,
            style: sacred.copyWith(
              fontSize: sacred.fontSize! * textScale,
              color: c.ink,
            ),
          ),
        ],
      ),
    );
  }
}
