import 'package:flutter/material.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/status_marks.dart';

/// A white box that holds several [SettingsRow]s.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, required this.rows});

  final List<SettingsRow> rows;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xl,
      padding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
      child: Column(children: rows),
    );
  }
}

/// One settings line: icon + label ... trailing (toggle, value or arrow).
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.trailing,
    this.danger = false,
    this.onTap,
  });

  final String icon;
  final String label;

  /// Grey text shown before the arrow (e.g. "متوسط").
  final String? value;

  /// Custom widget at the end (e.g. a toggle). If null → value + arrow.
  final Widget? trailing;

  /// Red row (logout).
  final bool danger;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final labelColor = danger ? c.textDanger : c.textPrimary;
    final iconColor = danger ? c.textDanger : c.textSecondary;

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
          child: Row(
            spacing: AppSpace.md,
            children: [
              AppIcon(icon, color: iconColor),
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.body.copyWith(color: labelColor),
                ),
              ),
              trailing ?? _ValueAndArrow(value: value),
            ],
          ),
        ),
      ),
    );
  }
}

class _ValueAndArrow extends StatelessWidget {
  const _ValueAndArrow({this.value});

  final String? value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpace.xs,
      children: [
        if (value != null)
          Text(
            value!,
            style: AppTextStyles.body.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        const ChevronMark(size: 18),
      ],
    );
  }
}
