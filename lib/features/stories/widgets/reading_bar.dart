import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/dot_progress.dart';

/// Bottom bar of the reader: % read with a line of dots, the
/// "saved on your account" note and the next-chapter button.
class ReadingBar extends StatelessWidget {
  const ReadingBar({
    super.key,
    required this.progress,
    required this.nextLabel,
    required this.onNext,
  });

  final double progress;
  final String nextLabel;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: c.s2,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.sheet),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.xxl,
            AppSpace.xl,
            AppSpace.xxl,
            AppSpace.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpace.lg,
            children: [
              Row(
                spacing: AppSpace.lg,
                children: [
                  Expanded(child: DotProgress.fraction(value: progress)),
                  Text(
                    '${(progress * 100).round()}%',
                    textDirection: TextDirection.ltr,
                    style: AppTextStyles.tabular(
                      AppTextStyles.title,
                    ).copyWith(color: c.ink),
                  ),
                ],
              ),
              Row(
                spacing: AppSpace.sm,
                children: [
                  Icon(AppIcons.cloudDone, size: AppIconSize.md, color: c.goldText),
                  Expanded(
                    child: Text(
                      StoriesStrings.progressSaved,
                      style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                    ),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: c.s3,
                      foregroundColor: c.ink,
                    ),
                    onPressed: onNext,
                    child: Text(nextLabel),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
