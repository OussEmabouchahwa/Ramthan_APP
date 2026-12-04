import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';

/// The qibla compass: a dial of dots (every 5°, bigger every 30°),
/// the four letters, a gold needle and the Kaaba on the ring.
/// The whole dial turns by -[heading] (phone compass), so the needle
/// always points to the real Qibla. A fixed triangle marks the phone top.
class QiblaDial extends StatelessWidget {
  const QiblaDial({
    super.key,
    required this.bearing,
    this.heading,
    this.size = 324,
    required this.letters,
  });

  /// Qibla angle from North, clockwise (degrees).
  final double bearing;

  /// Phone heading from the compass; null = no sensor (dial stays still).
  final double? heading;
  final double size;

  /// North, East, South, West letters (ش ق ج غ).
  final List<String> letters;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      label: '${bearing.round()}°',
      child: SizedBox(
        width: size,
        height: size + 14,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CustomPaint(
              size: Size.square(size),
              painter: _DialPainter(
                c: c,
                bearing: bearing,
                rotation: -(heading ?? 0),
                letters: letters,
                textDirection: Directionality.of(context),
              ),
            ),
            Positioned(
              top: 0,
              child: CustomPaint(
                size: const Size(16, 12),
                painter: _TrianglePainter(c.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter({
    required this.c,
    required this.bearing,
    required this.rotation,
    required this.letters,
    required this.textDirection,
  });

  final AppColors c;
  final double bearing;
  final double rotation;
  final List<String> letters;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    final o = size.center(Offset.zero);
    final s = size.width / 324; // drawn for 324 dp, then scaled
    final r = 148 * s;

    Offset at(double radius, double deg) {
      final a = (deg + rotation) * math.pi / 180;
      return o + Offset(math.sin(a), -math.cos(a)) * radius;
    }

    // Face and inner disc.
    canvas.drawCircle(o, size.width / 2, Paint()..color = c.s1);
    canvas.drawCircle(o, size.width / 2 - 58 * s, Paint()..color = c.ground);
    canvas.drawCircle(
      o,
      size.width / 2 - 58 * s,
      Paint()
        ..color = c.line
        ..style = PaintingStyle.stroke,
    );

    // Dots: every 5°, bigger and gold every 30°.
    for (var d = 0; d < 360; d += 5) {
      final major = d % 30 == 0;
      final color = d == 0
          ? c.gold
          : (major ? c.gold.withValues(alpha: 0.75) : c.line);
      canvas.drawCircle(
        at(r - 8 * s, d.toDouble()),
        (major ? 3.5 : 2) * s,
        Paint()..color = color,
      );
    }

    // Letters.
    for (var i = 0; i < 4; i++) {
      final painter = TextPainter(
        text: TextSpan(
          text: letters[i],
          style: AppTextStyles.label.copyWith(
            fontFamily: AppFonts.kufi,
            fontSize: 15 * s,
            color: i == 0 ? c.goldText : c.ink2,
          ),
        ),
        textDirection: textDirection,
      )..layout();
      painter.paint(
        canvas,
        at(r - 34 * s, i * 90.0) - painter.size.center(Offset.zero),
      );
    }

    // Needle: drawn pointing up, turned to the qibla.
    canvas.save();
    canvas.translate(o.dx, o.dy);
    canvas.rotate((bearing + rotation) * math.pi / 180);
    final needle = Path()
      ..moveTo(0, -(r - 62 * s))
      ..lineTo(7 * s, 0)
      ..lineTo(0, 34 * s)
      ..lineTo(-7 * s, 0)
      ..close();
    canvas.drawPath(needle, Paint()..color = c.gold);
    canvas.restore();
    canvas.drawCircle(o, 9 * s, Paint()..color = c.ground);
    canvas.drawCircle(
      o,
      9 * s,
      Paint()
        ..color = c.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3 * s,
    );

    // Kaaba on the ring.
    final k = at(r - 8 * s, bearing);
    canvas.save();
    canvas.translate(k.dx, k.dy);
    canvas.rotate((bearing + rotation) * math.pi / 180);
    final box = Rect.fromCenter(center: Offset.zero, width: 22 * s, height: 22 * s);
    final rrect = RRect.fromRectAndRadius(box, Radius.circular(3 * s));
    canvas.drawRRect(rrect, Paint()..color = const Color(0xFF07091C));
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = c.gold2
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5 * s,
    );
    canvas.drawRect(
      Rect.fromLTWH(box.left, -5 * s, box.width, 3.5 * s),
      Paint()..color = c.gold,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_DialPainter old) =>
      old.rotation != rotation || old.bearing != bearing || old.c != c;
}

class _TrianglePainter extends CustomPainter {
  const _TrianglePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_TrianglePainter old) => old.color != color;
}
