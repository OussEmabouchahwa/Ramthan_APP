import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';

/// "Liquid glass" surface: blurs what is behind it, a see-through tint,
/// a soft light sheen from the top corner and a thin bright edge.
/// Needs something behind it (shapes, art) to look like glass.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = AppRadius.group,
    this.padding = const EdgeInsets.all(AppSpace.lg),
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final shape = BorderRadius.circular(radius);
    final tint = c.s1.withValues(alpha: dark ? 0.42 : 0.5);

    return ClipRRect(
      borderRadius: shape,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: shape,
            border: Border.all(
              color: Colors.white.withValues(alpha: dark ? 0.16 : 0.8),
            ),
            // Sheen: light enters from the top corner, fades to the tint.
            gradient: LinearGradient(
              begin: AlignmentDirectional.topEnd.resolve(
                Directionality.of(context),
              ),
              end: Alignment.center,
              colors: [
                Colors.white.withValues(alpha: dark ? 0.10 : 0.55),
                tint,
              ],
            ),
          ),
          // Transparent material so ripples show on the glass.
          child: Material(
            type: MaterialType.transparency,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
