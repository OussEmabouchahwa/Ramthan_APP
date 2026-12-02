import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';

/// Gold box with advice on how to hold the phone.
class QiblaTip extends StatelessWidget {
  const QiblaTip({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return AppCard(
      color: c.accentSubtle,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpace.sm,
        children: [
          AppIcon(AppIcons.compass, size: 18, color: c.textAccent),
          Expanded(child: Text(QiblaStrings.tip, style: AppTextStyles.caption)),
        ],
      ),
    );
  }
}
