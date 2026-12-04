import 'package:flutter/material.dart';

import '../theme/theme_context.dart';

/// The signature "gold dots": a row of [count] dots, the first [filled]
/// in gold. With [showCurrent], the next one is a gold ring.
/// In RTL the row starts on the right, like the reading direction.
class DotProgress extends StatelessWidget {
  const DotProgress({
    super.key,
    required this.count,
    required this.filled,
    this.showCurrent = false,
    this.size = 6,
    this.gap = 5,
  }) : fraction = null;

  /// Shows [value] (0–1) as [count] dots.
  DotProgress.fraction({
    super.key,
    required double value,
    this.count = 20,
    this.size = 6,
    this.gap = 5,
  }) : filled = (value.clamp(0, 1) * count).round(),
       fraction = value.clamp(0, 1).toDouble(),
       showCurrent = false;

  final int count;
  final int filled;
  final bool showCurrent;
  final double size;
  final double gap;

  /// Set by [DotProgress.fraction]: it fits one line (fewer dots if narrow).
  final double? fraction;

  @override
  Widget build(BuildContext context) {
    final f = fraction;
    if (f == null) return _dots(context, count, filled);
    return LayoutBuilder(
      builder: (context, box) {
        final fit = ((box.maxWidth + gap) / (size + gap)).floor();
        final n = fit.clamp(1, count);
        return _dots(context, n, (f * n).round());
      },
    );
  }

  Widget _dots(BuildContext context, int count, int filled) {
    final c = context.colors;
    return Semantics(
      label: '$filled / $count',
      child: Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (var i = 0; i < count; i++)
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < filled
                    ? c.gold
                    : (showCurrent && i == filled ? c.ground : c.line),
                border: showCurrent && i == filled
                    ? Border.all(color: c.gold, width: 2)
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}
