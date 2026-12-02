import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';

/// Big round green button that shows the count. Tap = +1.
class TasbihCounter extends StatelessWidget {
  const TasbihCounter({super.key, required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpace.sm,
      children: [
        // Gold ring around the button.
        Container(
          width: 116,
          height: 116,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: c.textAccent, width: 2),
          ),
          child: Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: AppShadows.soft(c.shadow),
            ),
            child: Material(
              color: c.brand,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: Center(
                  child: Text(
                    '$count',
                    style: AppTextStyles.countdown.copyWith(
                      color: c.textOnBrand,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Text(
          AthkarStrings.tapToCount,
          style: AppTextStyles.caption.copyWith(color: c.textSecondary),
        ),
      ],
    );
  }
}
