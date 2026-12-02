import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';

/// The round compass with the needle pointing to the Qibla.
///
/// Everything is drawn for a 300x300 box (the Figma size) and then
/// scaled to [size], so it works on any screen.
class QiblaCompass extends StatelessWidget {
  const QiblaCompass({super.key, required this.bearing, required this.size});

  /// Qibla angle in degrees from North (clockwise).
  final double bearing;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final letterStyle = AppTextStyles.label.copyWith(color: c.textSecondary);

    // Letter at a given angle, 99px from the center (Figma position).
    Widget letter(String text, double angle, {Color? color}) {
      final radians = angle * math.pi / 180;
      return Align(
        alignment: Alignment(
          math.sin(radians) * 99 / 150,
          -math.cos(radians) * 99 / 150,
        ),
        child: Text(text, style: letterStyle.copyWith(color: color)),
      );
    }

    return SizedBox.square(
      dimension: size,
      child: FittedBox(
        child: SizedBox.square(
          dimension: 300,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _DialPainter(c, bearing)),
              ),
              letter(QiblaStrings.north, 0, color: c.textDanger),
              letter(QiblaStrings.east, 90),
              letter(QiblaStrings.south, 180),
              letter(QiblaStrings.west, 270),
              Positioned.fill(
                child: CustomPaint(painter: _NeedlePainter(c, bearing)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Converts a compass angle (0° = up, clockwise) to a point on a circle.
Offset _pointAt(Offset center, double radius, double degrees) {
  final r = degrees * math.pi / 180;
  return center + Offset(math.sin(r) * radius, -math.cos(r) * radius);
}

/// Circles, ticks and the small Kaaba marker.
class _DialPainter extends CustomPainter {
  _DialPainter(this.c, this.bearing);

  final AppColors c;
  final double bearing;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    // Outer and inner discs.
    canvas.drawCircle(center, 148, Paint()..color = c.surface);
    canvas.drawCircle(
      center,
      148,
      Paint()
        ..color = c.borderDefault
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    canvas.drawCircle(center, 112, Paint()..color = c.canvas);

    // 60 ticks: a long dark one every 30°, short light ones between.
    for (var i = 0; i < 60; i++) {
      final angle = i * 6.0;
      final isMajor = i % 5 == 0;
      final paint = Paint()
        ..color = isMajor ? c.textSecondary : c.borderDefault
        ..strokeWidth = isMajor ? 1.5 : 1
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        _pointAt(center, isMajor ? 128 : 133, angle),
        _pointAt(center, 140, angle),
        paint,
      );
    }

    // Kaaba marker on the ring, in the Qibla direction.
    final marker = _pointAt(center, 146, bearing);
    final box = Rect.fromCenter(center: marker, width: 18, height: 18);
    canvas.drawRRect(
      RRect.fromRectAndRadius(box, const Radius.circular(3)),
      Paint()..color = c.textPrimary,
    );
    canvas.drawRect(
      Rect.fromLTWH(box.left, box.top + 5, box.width, 3),
      Paint()..color = c.accent,
    );
  }

  @override
  bool shouldRepaint(_DialPainter old) => old.bearing != bearing || old.c != c;
}

/// The green needle + the small circle in the middle.
class _NeedlePainter extends CustomPainter {
  _NeedlePainter(this.c, this.bearing);

  final AppColors c;
  final double bearing;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(bearing * math.pi / 180);

    // Needle drawn pointing up, then rotated.
    final needle = Path()
      ..moveTo(0, -104)
      ..lineTo(14, 0)
      ..lineTo(0, 30)
      ..lineTo(-14, 0)
      ..close();
    canvas.drawPath(needle, Paint()..color = c.brand);
    canvas.restore();

    canvas.drawCircle(center, 7, Paint()..color = c.surface);
    canvas.drawCircle(
      center,
      7,
      Paint()
        ..color = c.brand
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(_NeedlePainter old) =>
      old.bearing != bearing || old.c != c;
}
