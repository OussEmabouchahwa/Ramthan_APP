import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import 'qibla_compass.dart';

/// The compass turning with the phone (phone compass sensor).
///
/// The whole dial turns by -heading, so "ش" always points to the real
/// North and the needle to the real Qibla. Without a sensor (web,
/// some phones) the dial stays still and a note explains it.
class LiveQiblaCompass extends StatelessWidget {
  const LiveQiblaCompass({
    super.key,
    required this.bearing,
    required this.size,
  });

  /// Qibla angle from North (degrees).
  final double bearing;
  final double size;

  /// How close (degrees) counts as "facing the Qibla".
  static const _tolerance = 5;

  @override
  Widget build(BuildContext context) {
    final events = kIsWeb ? null : FlutterCompass.events;
    if (events == null) return _withNote(context, heading: null);

    return StreamBuilder<CompassEvent>(
      stream: events,
      builder: (context, snapshot) =>
          _withNote(context, heading: snapshot.data?.heading),
    );
  }

  Widget _withNote(BuildContext context, {required double? heading}) {
    final c = context.colors;
    final facing =
        heading != null && _difference(heading, bearing) < _tolerance;

    final note = switch (heading) {
      null => QiblaStrings.noCompass,
      _ when facing => QiblaStrings.facingQibla,
      _ => QiblaStrings.instruction,
    };

    return Column(
      spacing: AppSpace.lg,
      children: [
        Text(
          note,
          textAlign: TextAlign.center,
          style: facing
              ? AppTextStyles.bodyStrong.copyWith(color: c.textBrand)
              : AppTextStyles.caption.copyWith(color: c.textSecondary),
        ),
        Transform.rotate(
          angle: -(heading ?? 0) * math.pi / 180,
          child: QiblaCompass(bearing: bearing, size: size),
        ),
      ],
    );
  }

  /// Smallest angle between two directions (0–180°).
  static double _difference(double a, double b) {
    final d = (a - b).abs() % 360;
    return d > 180 ? 360 - d : d;
  }
}
