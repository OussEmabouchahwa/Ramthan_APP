import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';

/// Numbers side by side on one surface, split by thin lines
/// (qibla distance, profile progress).
class StatPanel extends StatelessWidget {
  const StatPanel({super.key, required this.items});

  final List<({String value, String label})> items;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: c.s1,
        borderRadius: BorderRadius.circular(AppRadius.group),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            for (final (i, item) in items.indexed) ...[
              if (i > 0) VerticalDivider(width: 1, color: c.line),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpace.sm,
                    vertical: AppSpace.xl,
                  ),
                  child: Column(
                    spacing: AppSpace.xs,
                    children: [
                      Text(
                        item.value,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.tabular(
                          AppTextStyles.headline,
                        ).copyWith(color: c.ink),
                      ),
                      Text(
                        item.label,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
