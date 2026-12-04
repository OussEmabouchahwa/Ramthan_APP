import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';

/// Top of the login page: gold rosette, « سكينة » and the tagline.
class LoginHero extends StatelessWidget {
  const LoginHero({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      spacing: AppSpace.sm,
      children: [
        CustomPaint(
          size: const Size.square(44),
          painter: _RosettePainter(c.gold),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            AppStrings.appName,
            style: AppTextStyles.wordmarkLarge.copyWith(color: c.goldText),
          ),
        ),
        Text(
          AppStrings.tagline,
          textAlign: TextAlign.center,
          style: AppTextStyles.body.copyWith(color: c.ink2),
        ),
      ],
    );
  }
}

/// 8 dots on a circle + one in the middle (the app mark).
class _RosettePainter extends CustomPainter {
  const _RosettePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final o = size.center(Offset.zero);
    final r = size.width / 2 - 4;
    final dot = size.width * 0.09;
    canvas.drawCircle(o, dot * 1.3, paint);
    for (var k = 0; k < 8; k++) {
      final a = k * math.pi / 4;
      canvas.drawCircle(o + Offset(math.cos(a), math.sin(a)) * r, dot, paint);
    }
  }

  @override
  bool shouldRepaint(_RosettePainter old) => old.color != color;
}
