import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';

/// Filter pill ("Chip" in Figma). Green when selected.
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Material(
      color: selected ? c.brand : c.surface,
      shape: StadiumBorder(
        side: selected ? BorderSide.none : BorderSide(color: c.borderDefault),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: AppHeights.chip,
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTextStyles.label.copyWith(
              color: selected ? c.textOnBrand : c.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
