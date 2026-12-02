import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/theme_context.dart';

/// On/off switch with the design's look ("Toggle" in Figma, 46x28).
class AppToggle extends StatelessWidget {
  const AppToggle({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    const duration = Duration(milliseconds: 180);

    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: duration,
        width: 46,
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.xs),
        decoration: BoxDecoration(
          color: value ? c.brand : c.surfaceAlt,
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(
            color: value ? Colors.transparent : c.borderDefault,
          ),
        ),
        child: AnimatedAlign(
          duration: duration,
          // On = knob at the end (left in Arabic).
          alignment: value
              ? AlignmentDirectional.centerEnd
              : AlignmentDirectional.centerStart,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: value ? c.textOnBrand : c.surface,
              shape: BoxShape.circle,
              boxShadow: AppShadows.soft(c.shadow),
            ),
          ),
        ),
      ),
    );
  }
}
