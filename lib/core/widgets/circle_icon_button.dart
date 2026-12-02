import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';
import 'app_icon.dart';

/// Look of a [CircleIconButton].
enum CircleIconButtonStyle {
  /// Filled circle with a thin border (bell, search, +/-).
  surface,

  /// Only the icon (back arrow, bookmark).
  ghost,
}

/// Round 40x40 button with one icon ("IconButton" in Figma).
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.style = CircleIconButtonStyle.surface,
    this.tooltip,
  });

  final String icon;
  final VoidCallback? onPressed;
  final CircleIconButtonStyle style;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isSurface = style == CircleIconButtonStyle.surface;

    final button = Material(
      color: isSurface ? c.surface : Colors.transparent,
      shape: CircleBorder(
        side: isSurface ? BorderSide(color: c.borderSubtle) : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox.square(
          dimension: AppHeights.iconButton,
          child: Center(child: AppIcon(icon)),
        ),
      ),
    );

    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}
