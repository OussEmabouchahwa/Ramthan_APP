import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../data/quran_models.dart';
import '../data/quran_repository.dart';

/// The verses written one after the other, like in a mushaf:
/// "… text ﴿1﴾ text ﴿2﴾ …"
class SurahText extends StatelessWidget {
  const SurahText({
    super.key,
    required this.surah,
    required this.ayahs,
    this.textScale = 1,
  });

  final Surah surah;
  final List<Ayah> ayahs;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = AppTextStyles.sacredLarge.copyWith(
      fontSize: AppTextStyles.sacredLarge.fontSize! * textScale,
    );
    final numberStyle = style.copyWith(color: c.textAccent);

    return AppCard(
      radius: AppRadius.xl,
      padding: const EdgeInsets.all(AppSpace.xl),
      child: Column(
        spacing: AppSpace.lg,
        children: [
          if (surah.hasBasmala)
            Text(
              QuranRepository.basmala,
              textAlign: TextAlign.center,
              style: style.copyWith(color: c.textBrand),
            ),
          Text.rich(
            TextSpan(
              children: [
                for (final ayah in ayahs) ...[
                  TextSpan(text: '${ayah.text} '),
                  TextSpan(
                    text: '﴿${toArabicDigits(ayah.number)}﴾ ',
                    style: numberStyle,
                  ),
                ],
              ],
            ),
            textAlign: TextAlign.justify,
            style: style,
          ),
        ],
      ),
    );
  }
}
