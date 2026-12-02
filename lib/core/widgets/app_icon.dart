import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';

/// Shows one SVG icon from [AppIcons] in any color.
///   AppIcon(AppIcons.bell, color: c.textBrand)
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.asset, {
    super.key,
    this.size = AppIconSize.md,
    this.color,
  });

  final String asset;
  final double size;

  /// Default: textPrimary.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        color ?? context.colors.textPrimary,
        BlendMode.srcIn,
      ),
    );
  }
}
