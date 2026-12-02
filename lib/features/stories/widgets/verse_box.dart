import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';

/// Gold box with a Quran verse and its reference.
class VerseBox extends StatelessWidget {
  const VerseBox({
    super.key,
    required this.verse,
    required this.reference,
    this.textScale = 1,
  });

  final String verse;
  final String reference;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = AppTextStyles.sacredLarge;

    return AppCard(
      color: c.accentSubtle,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.all(AppSpace.xl),
      child: Column(
        spacing: AppSpace.sm,
        children: [
          Text(
            verse,
            textAlign: TextAlign.center,
            style: style.copyWith(fontSize: style.fontSize! * textScale),
          ),
          Text(
            reference,
            style: AppTextStyles.caption.copyWith(color: c.textAccent),
          ),
        ],
      ),
    );
  }
}
