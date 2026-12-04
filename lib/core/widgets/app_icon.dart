import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// An SVG icon that behaves like [Icon]: same default size and color
/// (from the surrounding IconTheme), so it works inside NavigationBar,
/// buttons and list tiles.
class SvgIcon extends StatelessWidget {
  const SvgIcon(this.asset, {super.key, this.size, this.color});

  final String asset;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final s = size ?? theme.size ?? 24;
    return SvgPicture.asset(
      asset,
      width: s,
      height: s,
      colorFilter: ColorFilter.mode(
        color ?? theme.color ?? Colors.black,
        BlendMode.srcIn,
      ),
    );
  }
}
