import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';

/// The rounded box used almost everywhere in the design.
/// Default look = surface color + subtle border + radius 16.
///
///   AppCard(child: Text('…'))
///   AppCard(color: c.brand, borderColor: Colors.transparent, child: …)
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpace.lg),
    this.radius = AppRadius.lg,
    this.color,
    this.borderColor,
    this.borderWidth = 1,
    this.shadow,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Default: surface.
  final Color? color;

  /// Default: borderSubtle. Use Colors.transparent for no border.
  final Color? borderColor;
  final double borderWidth;
  final List<BoxShadow>? shadow;

  /// When set, the card is clickable (with ripple).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(
        color: borderColor ?? c.borderSubtle,
        width: borderWidth,
      ),
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadow,
      ),
      child: Material(
        color: color ?? c.surface,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
