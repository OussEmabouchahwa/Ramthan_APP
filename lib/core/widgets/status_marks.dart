import 'package:flutter/material.dart';

import '../theme/app_icons.dart';
import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';
import 'app_icon.dart';

/// Small green circle with a check ✓ — "this item is finished".
class DoneMark extends StatelessWidget {
  const DoneMark({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.brandSubtle, shape: BoxShape.circle),
      child: AppIcon(AppIcons.check, size: AppIconSize.sm, color: c.textBrand),
    );
  }
}

/// Grey arrow ‹ — "open this item".
class ChevronMark extends StatelessWidget {
  const ChevronMark({super.key, this.size = AppIconSize.md});

  final double size;

  @override
  Widget build(BuildContext context) {
    return AppIcon(
      AppIcons.chevronLeft,
      size: size,
      color: context.colors.textSecondary,
    );
  }
}

/// Returns the right mark for a finished / not finished item.
Widget doneOrChevron({required bool done}) =>
    done ? const DoneMark() : const ChevronMark();
