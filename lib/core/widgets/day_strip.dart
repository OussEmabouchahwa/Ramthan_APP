import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';

/// One station of the [DayStrip].
typedef StripStation = ({String name, String time});

/// The 5 prayers of the day on a rail (home).
/// Passed = full gold dot, next = double ring, upcoming = empty ring.
/// The gold rail grows from the start (right in RTL) up to now.
class DayStrip extends StatelessWidget {
  const DayStrip({
    super.key,
    required this.stations,
    required this.nextIndex,
    required this.progress,
  });

  final List<StripStation> stations;

  /// Index of the next prayer; `stations.length` when all have passed.
  final int nextIndex;

  /// 0–1: how far we are from the previous prayer to the next one.
  final double progress;

  static const _dot = 20.0;
  static const _edge = 9.0; // first and last dots sit 9 dp from the edges

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final scaler = MediaQuery.textScalerOf(context);
    final height = _dot + 8 + scaler.scale(13) * 1.3 + scaler.scale(12) * 1.4;
    final segments = stations.length - 1;
    final done = (nextIndex == 0 ? 0.0 : nextIndex - 1 + progress).clamp(
      0.0,
      segments.toDouble(),
    );

    return LayoutBuilder(
      builder: (context, box) {
        final inner = box.maxWidth - 2 * _edge;
        // Distance from the start edge → physical x.
        double x(double fromStart) =>
            rtl ? box.maxWidth - fromStart : fromStart;
        double stationX(int i) => x(_edge + inner * i / segments);

        Widget rail(double length, Color color) => Positioned(
          top: _dot / 2 - 1,
          left: rtl ? x(_edge) - length : _edge,
          width: length,
          height: 2,
          child: ColoredBox(color: color),
        );

        return SizedBox(
          height: height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              rail(inner, c.line),
              rail(inner * done / segments, c.gold),
              for (var i = 0; i < stations.length; i++)
                Positioned(
                  top: 0,
                  left: stationX(i) - 32,
                  width: 64,
                  child: _Station(
                    station: stations[i],
                    state: i < nextIndex
                        ? _State.past
                        : (i == nextIndex ? _State.next : _State.upcoming),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

enum _State { past, next, upcoming }

class _Station extends StatelessWidget {
  const _Station({required this.station, required this.state});

  final StripStation station;
  final _State state;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isNext = state == _State.next;
    return Column(
      children: [
        CustomPaint(
          size: const Size.square(DayStrip._dot),
          painter: StationDotPainter(
            gold: c.gold,
            ring: c.ink3,
            fill: c.ground,
            filled: state == _State.past,
            current: isNext,
            haloGap: 4,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          station.name,
          maxLines: 1,
          style: AppTextStyles.labelSmall.copyWith(
            fontSize: 13,
            color: isNext ? c.ink : c.ink2,
          ),
        ),
        Text(
          station.time,
          style: AppTextStyles.tabular(
            AppTextStyles.caption,
          ).copyWith(color: c.ink3),
        ),
      ],
    );
  }
}

/// A prayer dot: empty ring, full gold dot, or current (gold ring with a
/// center dot and, when [haloGap] > 0, a thin outer gold ring).
class StationDotPainter extends CustomPainter {
  const StationDotPainter({
    required this.gold,
    required this.ring,
    required this.fill,
    required this.filled,
    required this.current,
    this.haloGap = 0,
  });

  final Color gold;
  final Color ring;
  final Color fill;
  final bool filled;
  final bool current;
  final double haloGap;

  @override
  void paint(Canvas canvas, Size size) {
    final o = size.center(Offset.zero);
    final r = size.width / 2;
    Paint stroke(Color color, double w) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w;

    canvas.drawCircle(o, r, Paint()..color = filled ? gold : fill);
    canvas.drawCircle(o, r - 1, stroke(filled || current ? gold : ring, 2));
    if (current) {
      canvas.drawCircle(o, r * 0.4, Paint()..color = gold);
      if (haloGap > 0) canvas.drawCircle(o, r + haloGap + 0.5, stroke(gold, 1));
    }
  }

  @override
  bool shouldRepaint(StationDotPainter old) =>
      old.filled != filled ||
      old.current != current ||
      old.gold != gold ||
      old.fill != fill;
}
