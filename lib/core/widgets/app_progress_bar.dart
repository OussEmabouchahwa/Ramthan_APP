import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';

/// Thin rounded progress bar (gold on a light track).
/// [value] goes from 0.0 to 1.0.
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({super.key, required this.value, this.width = 160});

  final double value;

  /// Use double.infinity to take all the available width.
  final double width;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return SizedBox(
      width: width,
      height: AppHeights.progressBar,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: LinearProgressIndicator(
          value: value.clamp(0.0, 1.0),
          backgroundColor: c.surfaceAlt,
          color: c.accent,
          minHeight: AppHeights.progressBar,
        ),
      ),
    );
  }
}
