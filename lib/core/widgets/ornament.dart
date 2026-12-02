import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_icons.dart';
import '../theme/theme_context.dart';

/// The decorative 8-point star from the design.
/// Used in the login hero, the next-prayer card and the story medallions.
class Ornament extends StatelessWidget {
  const Ornament({super.key, required this.size, this.opacity = 1, this.color});

  final double size;
  final double opacity;

  /// Default: textAccent (gold).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: SvgPicture.asset(
        AppIcons.star8,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(
          color ?? context.colors.textAccent,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
