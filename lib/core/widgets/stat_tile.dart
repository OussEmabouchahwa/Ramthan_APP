import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'app_card.dart';

/// A small card with a value on top and a caption under it.
/// Used in the qibla page ("جيدة / دقة البوصلة") and the profile stats.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.value,
    required this.label,
    this.big = false,
  });

  final String value;
  final String label;

  /// true = big green number (profile), false = normal text (qibla).
  final bool big;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return AppCard(
      padding: EdgeInsets.symmetric(
        vertical: AppSpace.md,
        horizontal: big ? AppSpace.sm : AppSpace.lg,
      ),
      child: Column(
        spacing: AppSpace.xxs,
        children: [
          Text(
            value,
            style: big
                ? AppTextStyles.h1.copyWith(color: c.textBrand)
                : AppTextStyles.bodyStrong,
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// A row of [StatTile]s with the same width.
class StatRow extends StatelessWidget {
  const StatRow({super.key, required this.tiles, this.spacing = AppSpace.md});

  final List<StatTile> tiles;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: spacing,
      children: [for (final tile in tiles) Expanded(child: tile)],
    );
  }
}
