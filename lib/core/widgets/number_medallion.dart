import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'ornament.dart';

/// Gold star with a number inside (stories list, surahs list).
class NumberMedallion extends StatelessWidget {
  const NumberMedallion({super.key, required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Ornament(size: 48),
          Text(
            '$number',
            style: AppTextStyles.label.copyWith(
              color: context.colors.textAccent,
            ),
          ),
        ],
      ),
    );
  }
}
