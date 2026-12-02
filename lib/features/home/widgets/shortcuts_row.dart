import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/icon_box.dart';

/// Data of one shortcut tile.
class Shortcut {
  const Shortcut({
    required this.icon,
    required this.label,
    required this.tone,
    required this.onTap,
  });

  final String icon;
  final String label;
  final IconBoxTone tone;
  final VoidCallback onTap;
}

/// 4 square tiles: الأحاديث، القصص، القبلة، الأذكار.
class ShortcutsRow extends StatelessWidget {
  const ShortcutsRow({super.key, required this.shortcuts});

  final List<Shortcut> shortcuts;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpace.md,
      children: [
        for (final s in shortcuts) Expanded(child: _ShortcutTile(shortcut: s)),
      ],
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({required this.shortcut});

  final Shortcut shortcut;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: shortcut.onTap,
      padding: const EdgeInsets.symmetric(
        vertical: AppSpace.md,
        horizontal: AppSpace.xs,
      ),
      child: Column(
        spacing: AppSpace.sm,
        children: [
          IconBox(icon: shortcut.icon, tone: shortcut.tone),
          Text(
            shortcut.label,
            style: AppTextStyles.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
