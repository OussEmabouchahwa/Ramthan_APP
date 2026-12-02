import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/app_progress_bar.dart';
import '../../../core/widgets/circle_icon_button.dart';

/// Bottom bar of the reader: progress + text size buttons + "saved" note.
class ReadingBar extends StatelessWidget {
  const ReadingBar({
    super.key,
    required this.progress,
    required this.onBiggerText,
    required this.onSmallerText,
  });

  final double progress;
  final VoidCallback onBiggerText;
  final VoidCallback onSmallerText;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final percent = (progress * 100).round();

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
        boxShadow: AppShadows.soft(c.shadow),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.xl,
            AppSpace.lg,
            AppSpace.xl,
            AppSpace.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpace.md,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpace.xs,
                      children: [
                        Text(
                          StoriesStrings.percentOfStory(percent),
                          style: AppTextStyles.label,
                        ),
                        AppProgressBar(value: progress),
                      ],
                    ),
                  ),
                  CircleIconButton(
                    icon: AppIcons.plus,
                    onPressed: onBiggerText,
                  ),
                  const SizedBox(width: AppSpace.sm),
                  Text(StoriesStrings.fontSizeLetter, style: AppTextStyles.h2),
                  const SizedBox(width: AppSpace.sm),
                  CircleIconButton(
                    icon: AppIcons.minus,
                    onPressed: onSmallerText,
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpace.xs,
                children: [
                  AppIcon(
                    AppIcons.cloudCheck,
                    size: AppIconSize.sm,
                    color: c.textBrand,
                  ),
                  Text(
                    StoriesStrings.progressSaved,
                    style: AppTextStyles.caption.copyWith(color: c.textBrand),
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
