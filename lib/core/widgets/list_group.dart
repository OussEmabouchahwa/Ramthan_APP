import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../theme/app_icons.dart';
import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';

/// A rounded surface (s1, radius 24) holding [ListTile]s with dividers
/// between them. The only "card" of the design.
class ListGroup extends StatelessWidget {
  const ListGroup({super.key, required this.children, this.padding});

  final List<Widget> children;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final light = Theme.of(context).brightness == Brightness.light;
    return Container(
      clipBehavior: Clip.antiAlias,
      padding: padding ?? const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: c.s1,
        borderRadius: BorderRadius.circular(AppRadius.group),
        boxShadow: light
            ? const [
                BoxShadow(
                  color: Color(0x0F141B4D),
                  offset: Offset(0, 1),
                  blurRadius: 2,
                ),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) const Divider(),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

/// Leading icon box of a list tile: 44 dp, radius 14, s3, gold icon.
class ListLead extends StatelessWidget {
  const ListLead({super.key, required this.icon});

  /// An [Icon] or SvgIcon.
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: c.s3,
        borderRadius: BorderRadius.circular(AppRadius.icon),
      ),
      child: IconTheme(
        data: IconThemeData(color: c.goldText, size: AppIconSize.md),
        child: Center(child: icon),
      ),
    );
  }
}

/// The "‹" at the end of a tappable row (RTL: points left).
class ListChevron extends StatelessWidget {
  const ListChevron({super.key});

  @override
  Widget build(BuildContext context) =>
      Icon(AppIcons.next, color: context.colors.ink3);
}

/// « ✓ تمّ » in gold at the end of a finished row.
class ListDone extends StatelessWidget {
  const ListDone({super.key});

  @override
  Widget build(BuildContext context) {
    final gold = context.colors.goldText;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpace.xs,
      children: [
        Icon(AppIcons.check, color: gold, size: AppIconSize.md),
        Text(AppStrings.done, style: AppTextStyles.label.copyWith(color: gold)),
      ],
    );
  }
}
