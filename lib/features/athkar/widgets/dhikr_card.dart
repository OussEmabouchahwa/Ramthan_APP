import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import '../data/athkar_models.dart';

/// Card with one dhikr.
/// - done   : grey card, "✓ تمّ"
/// - active : white card with green border, "count / repeat"
class DhikrCard extends StatelessWidget {
  const DhikrCard({
    super.key,
    required this.dhikr,
    required this.done,
    this.count = 0,
    this.textScale = 1,
  });

  final Dhikr dhikr;
  final bool done;

  /// How many times it was said (active card only).
  final int count;

  /// Bigger / smaller dhikr text (from the "text size" button).
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final sacred = AppTextStyles.sacredLarge;

    return AppCard(
      radius: AppRadius.xl,
      padding: const EdgeInsets.all(AppSpace.xl),
      color: done ? c.surfaceAlt : c.surface,
      borderColor: done ? Colors.transparent : c.borderBrand,
      borderWidth: 1.5,
      child: Column(
        spacing: AppSpace.lg,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  AthkarStrings.repeat(dhikr.repeat),
                  style: AppTextStyles.caption.copyWith(color: c.textSecondary),
                ),
              ),
              _StatusPill(done: done, count: count, repeat: dhikr.repeat),
            ],
          ),
          Text(
            dhikr.text,
            textAlign: TextAlign.center,
            style: sacred.copyWith(
              fontSize: sacred.fontSize! * textScale,
              color: done ? c.textSecondary : c.textPrimary,
            ),
          ),
          Container(width: 48, height: 1, color: c.textAccent),
          Text(
            dhikr.source,
            style: AppTextStyles.caption.copyWith(color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.done,
    required this.count,
    required this.repeat,
  });

  final bool done;
  final int count;
  final int repeat;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = AppTextStyles.label.copyWith(color: c.textBrand);

    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.md),
      decoration: BoxDecoration(
        color: c.brandSubtle,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpace.xs,
        children: done
            ? [
                AppIcon(
                  AppIcons.check,
                  size: AppIconSize.xs,
                  color: c.textBrand,
                ),
                Text(AppStrings.done, style: style),
              ]
            : [Text('$count / $repeat', style: style)],
      ),
    );
  }
}
