import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/circle_icon_button.dart';

/// Date + "السلام عليكم، أسامة" + bell button.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.userName, required this.today});

  final String userName;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.xs, bottom: AppSpace.lg),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpace.xxs,
              children: [
                Text(
                  formatShortDate(today),
                  style: AppTextStyles.caption.copyWith(color: c.textSecondary),
                ),
                Text(
                  '${HomeStrings.greeting} $userName',
                  style: AppTextStyles.h1,
                ),
              ],
            ),
          ),
          CircleIconButton(icon: AppIcons.bell, onPressed: () {}),
        ],
      ),
    );
  }
}
