import 'package:flutter/material.dart';

import '../theme/app_icons.dart';
import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'day_strip.dart';

/// One row of the [PrayerTimetable].
class TimetableRow {
  const TimetableRow({
    required this.name,
    required this.time,
    required this.alertOn,
    this.minor = false,
    this.onToggleAlert,
  });

  final String name;
  final String time;
  final bool alertOn;
  final bool minor; // sunrise: smaller dot, lighter name
  final VoidCallback? onToggleAlert;
}

/// The day's prayers in a column with a vertical "spine" of gold dots
/// (prayer screen). The next prayer's row is highlighted, with [badge].
class PrayerTimetable extends StatelessWidget {
  const PrayerTimetable({
    super.key,
    required this.rows,
    required this.nextIndex,
    required this.progress,
    this.badge,
  });

  final List<TimetableRow> rows;

  /// Index of the next prayer; -1 when it is not on this day.
  final int nextIndex;

  /// 0–1 from the previous row to the next one (gold spine).
  final double progress;
  final String? badge;

  static const _rowHeight = AppHeights.timetableRow;
  static const _dotCenter = 32.0; // from the group's start edge

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final scaler = MediaQuery.textScalerOf(context);
    final rowHeight = _rowHeight * scaler.scale(1).clamp(1, 1.3);
    final light = Theme.of(context).brightness == Brightness.light;

    // How many rows the gold spine covers, from the first dot.
    final gold = nextIndex <= 0 ? 0.0 : (nextIndex - 1 + progress) * rowHeight;

    return Container(
      padding: const EdgeInsets.all(AppSpace.sm),
      decoration: BoxDecoration(
        color: c.s1,
        borderRadius: BorderRadius.circular(AppRadius.group),
        boxShadow: light
            ? const [BoxShadow(color: Color(0x0F141B4D), blurRadius: 2)]
            : null,
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            start: _dotCenter - AppSpace.sm - 1,
            top: rowHeight / 2,
            bottom: rowHeight / 2,
            width: 2,
            child: ColoredBox(
              color: c.line,
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: 2,
                  height: gold.clamp(0, (rows.length - 1) * rowHeight),
                  child: ColoredBox(color: c.gold),
                ),
              ),
            ),
          ),
          Column(
            children: [
              for (var i = 0; i < rows.length; i++)
                _Row(
                  row: rows[i],
                  height: rowHeight,
                  past: nextIndex < 0 ? false : i < nextIndex,
                  isNext: i == nextIndex,
                  badge: i == nextIndex ? badge : null,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.row,
    required this.height,
    required this.past,
    required this.isNext,
    this.badge,
  });

  final TimetableRow row;
  final double height;
  final bool past;
  final bool isNext;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dot = row.minor ? 10.0 : 16.0;
    final dim = past || row.minor;

    return Semantics(
      container: true,
      selected: isNext,
      child: Container(
        height: height,
        padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
        decoration: BoxDecoration(
          color: isNext ? c.s3 : null,
          borderRadius: BorderRadius.circular(AppRadius.row),
        ),
        child: Row(
          spacing: AppSpace.md,
          children: [
            SizedBox(
              width: 24,
              child: Center(
                child: CustomPaint(
                  size: Size.square(dot),
                  painter: StationDotPainter(
                    gold: c.gold,
                    ring: c.ink3,
                    fill: isNext ? c.s3 : c.s1,
                    filled: past,
                    current: isNext,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  // The name stays whole; the badge shrinks first (big fonts).
                  Text(
                    row.name,
                    maxLines: 1,
                    style: AppTextStyles.title.copyWith(
                      fontSize: 17,
                      fontWeight: row.minor ? FontWeight.w400 : FontWeight.w500,
                      color: dim ? c.ink2 : c.ink,
                    ),
                  ),
                  if (badge != null)
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color:
                                Theme.of(context).brightness == Brightness.light
                                ? c.gold2
                                : c.gold,
                            borderRadius: BorderRadius.circular(AppRadius.chip),
                          ),
                          child: Text(
                            badge!,
                            style: AppTextStyles.labelSmall.copyWith(
                              color: c.onGold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Text(
              row.time,
              style: AppTextStyles.time.copyWith(
                color: isNext ? c.gold2 : (past ? c.ink2 : c.ink),
              ),
            ),
            IconButton(
              onPressed: row.onToggleAlert,
              tooltip: row.name,
              isSelected: row.alertOn,
              icon: Icon(AppIcons.bellOff, color: c.ink2),
              selectedIcon: Icon(AppIcons.bell, color: c.goldText),
            ),
          ],
        ),
      ),
    );
  }
}
