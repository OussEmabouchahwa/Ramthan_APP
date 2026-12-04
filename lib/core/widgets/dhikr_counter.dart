import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';

/// The round counter button with a ring of [total] dots around it.
/// One dot fills at each tap; the next one is circled.
/// Tap = +1 with a light vibration, a strong one when complete.
class DhikrCounter extends StatelessWidget {
  const DhikrCounter({
    super.key,
    required this.count,
    required this.total,
    required this.onTap,
    required this.ofLabel,
    this.size = 300,
  });

  final int count;
  final int total;
  final VoidCallback onTap;

  /// "من 33" under the number.
  final String ofLabel;
  final double size;

  void _tap() {
    if (count >= total) return;
    HapticFeedback.lightImpact();
    if (count + 1 == total) HapticFeedback.heavyImpact();
    onTap();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final light = Theme.of(context).brightness == Brightness.light;
    final pad = size - 88; // 44 dp between the dots and the button

    return Semantics(
      button: true,
      label: '$count $ofLabel',
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size.square(size),
              painter: _RingPainter(
                total: total,
                count: count,
                gold: c.gold,
                current: c.gold2,
                empty: c.line,
                ground: c.ground,
              ),
            ),
            Container(
              width: pad,
              height: pad,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: c.shadow,
                    offset: const Offset(0, 10),
                    blurRadius: 30,
                  ),
                ],
              ),
              child: Material(
                color: light ? c.s1 : c.s2,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: _tap,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FittedBox(
                        child: Text(
                          '$count',
                          style: AppTextStyles.displaySmall.copyWith(
                            fontSize: 76,
                            height: 1,
                            color: c.ink,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        ofLabel,
                        style: AppTextStyles.tabular(
                          AppTextStyles.body,
                        ).copyWith(color: c.ink2),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.total,
    required this.count,
    required this.gold,
    required this.current,
    required this.empty,
    required this.ground,
  });

  final int total;
  final int count;
  final Color gold;
  final Color current;
  final Color empty;
  final Color ground;

  @override
  void paint(Canvas canvas, Size size) {
    if (total <= 0) return;
    final o = size.center(Offset.zero);
    final radius = size.width / 2 - 10;
    // Smaller dots when there are many (e.g. 100), so they never touch.
    final dot = math.min(10.0, 2 * math.pi * radius / total * 0.55);

    for (var k = 0; k < total; k++) {
      // Starts at the top and goes clockwise.
      final a = -math.pi / 2 + k * 2 * math.pi / total;
      final p = o + Offset(math.cos(a), math.sin(a)) * radius;
      if (k == count) {
        canvas.drawCircle(p, dot * 0.7, Paint()..color = ground);
        canvas.drawCircle(
          p,
          dot * 0.7,
          Paint()
            ..color = current
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      } else {
        canvas.drawCircle(p, dot / 2, Paint()..color = k < count ? gold : empty);
      }
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.count != count || old.total != total || old.gold != gold;
}
