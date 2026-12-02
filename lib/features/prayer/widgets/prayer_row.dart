import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import '../data/prayer.dart';

/// One line: icon + name (right) ... time + bell (left).
/// - passed   : grey text
/// - next     : green background + "القادمة" badge
/// - upcoming : normal
class PrayerRow extends StatelessWidget {
  const PrayerRow({
    super.key,
    required this.prayer,
    required this.status,
    required this.onToggleAlert,
  });

  final Prayer prayer;
  final PrayerStatus status;
  final VoidCallback onToggleAlert;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isNext = status == PrayerStatus.next;
    final isPassed = status == PrayerStatus.passed;

    final textColor = isNext
        ? c.textOnBrand
        : (isPassed ? c.textSecondary : c.textPrimary);
    final iconColor = isNext ? c.textOnBrand : c.textBrand;
    final textStyle = AppTextStyles.bodyStrong.copyWith(color: textColor);

    return AppCard(
      color: isNext ? c.brand : null,
      borderColor: isNext ? Colors.transparent : null,
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
      child: SizedBox(
        height: 60,
        child: Row(
          spacing: AppSpace.md,
          children: [
            AppIcon(prayer.icon, color: iconColor),
            Text(prayer.name, style: textStyle),
            if (isNext) _NextBadge(),
            const Spacer(),
            Text(formatClock(prayer.time), style: textStyle),
            // Bell: tap to turn the adhan alert on/off.
            GestureDetector(
              onTap: onToggleAlert,
              child: AppIcon(
                prayer.alertOn ? AppIcons.bell : AppIcons.bellOff,
                color: prayer.alertOn ? textColor : c.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NextBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: c.accent,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        PrayerStrings.nextBadge,
        style: AppTextStyles.labelSmall.copyWith(color: c.textOnBrand),
      ),
    );
  }
}
