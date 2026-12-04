import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_page.dart';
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
    final style = AppTextStyles.verse.copyWith(
      fontSize: AppTextStyles.verse.fontSize! * textScale,
      color: c.ink,
    );
    final numberStyle = style.copyWith(color: c.goldText);
    return Inset(
      child: Column(
        spacing: AppSpace.lg,
        children: [
          if (surah.hasBasmala)
            Text(
              QuranRepository.basmala,
              textAlign: TextAlign.center,
              style: style.copyWith(color: c.gold2),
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
