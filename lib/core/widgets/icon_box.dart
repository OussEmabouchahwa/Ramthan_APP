import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';
import 'app_icon.dart';

/// Color family of an [IconBox].
enum IconBoxTone { brand, accent }

/// A small rounded square with an icon in the middle.
/// Used by shortcuts, athkar rows and the "continue" card thumbnail.
class IconBox extends StatelessWidget {
  const IconBox({
    super.key,
    required this.icon,
    this.tone = IconBoxTone.brand,
    this.size = 44,
    this.iconSize = AppIconSize.lg,
  });

  final String icon;
  final IconBoxTone tone;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isBrand = tone == IconBoxTone.brand;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isBrand ? c.brandSubtle : c.accentSubtle,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: AppIcon(
        icon,
        size: iconSize,
        color: isBrand ? c.textBrand : c.textAccent,
      ),
    );
  }
}
