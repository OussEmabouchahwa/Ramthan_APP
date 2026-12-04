import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/location/app_location.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/messages.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/qibla_dial.dart';
import '../../core/widgets/stat_panel.dart';
import 'data/qibla_info.dart';

/// 04 · اتجاه القبلة
class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  /// "استعمل موقعي": ask the GPS for the current position.
  Future<void> _useMyLocation(BuildContext context) async {
    try {
      await locationRepository.updateFromGps();
    } catch (error) {
      if (context.mounted) showMessage(context, error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: QiblaStrings.title,
      actions: [
        IconButton(
          icon: const Icon(AppIcons.myLocation),
          tooltip: QiblaStrings.useMyLocation,
          onPressed: () => _useMyLocation(context),
        ),
      ],
      children: [
        // New city → load the direction again.
        ValueListenableBuilder(
          valueListenable: locationRepository.current,
          builder: (context, place, _) => AsyncView<QiblaInfo>(
            key: ValueKey(place.key),
            load: qiblaRepository.fetch,
            builder: (context, info) => _QiblaContent(info: info, place: place),
          ),
        ),
      ],
    );
  }
}

class _QiblaContent extends StatelessWidget {
  const _QiblaContent({required this.info, required this.place});

  final QiblaInfo info;
  final AppLocation place;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // The dial turns with the phone compass (none on web / some phones).
    final events = kIsWeb ? null : FlutterCompass.events;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 6,
          children: [
            Icon(AppIcons.pin, size: AppIconSize.sm, color: c.ink2),
            Flexible(
              child: Text(
                '${info.city} · $_ltr${_coordinates(place)}$_pdi',
                style: AppTextStyles.tabular(
                  AppTextStyles.body,
                ).copyWith(color: c.ink2),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.lg),
        StreamBuilder<CompassEvent>(
          stream: events,
          builder: (context, snapshot) => _Compass(
            bearing: info.bearing,
            heading: events == null ? null : snapshot.data?.heading,
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        StatPanel(
          items: [
            (
              value: '${formatNumber(info.distanceKm)} ${QiblaStrings.km}',
              label: QiblaStrings.distance,
            ),
            (value: info.city, label: QiblaStrings.city),
          ],
        ),
      ],
    );
  }

  static final _ltr = String.fromCharCode(0x2066); // left-to-right isolate
  static final _pdi = String.fromCharCode(0x2069); // pop directional isolate

  static String _coordinates(AppLocation p) {
    String part(double v, String pos, String neg) =>
        '${v.abs().toStringAsFixed(2)}°${v >= 0 ? pos : neg}';
    return '${part(p.latitude, 'N', 'S')} ${part(p.longitude, 'E', 'W')}';
  }
}

/// Dial, the big angle and the "turn the phone" banner.
class _Compass extends StatelessWidget {
  const _Compass({required this.bearing, required this.heading});

  final double bearing;
  final double? heading;

  /// How close (degrees) counts as "facing the Qibla".
  static const _tolerance = 5;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final h = heading;
    // Signed turn from the phone to the Qibla, -180…180 (+ = to the right).
    final turn = h == null ? 0.0 : ((bearing - h + 540) % 360) - 180;
    final facing = h != null && turn.abs() < _tolerance;
    final note = switch (h) {
      null => QiblaStrings.noCompass,
      _ when facing => QiblaStrings.facingQibla,
      _ => turn > 0 ? QiblaStrings.turnRight : QiblaStrings.turnLeft,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, box) => Center(
            child: QiblaDial(
              bearing: bearing,
              heading: h,
              size: math.min(324, box.maxWidth),
              letters: const [
                QiblaStrings.north,
                QiblaStrings.east,
                QiblaStrings.south,
                QiblaStrings.west,
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpace.xxl),
        Text(
          '${bearing.round()}°',
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: AppTextStyles.display.copyWith(color: c.goldText),
        ),
        Text(
          QiblaStrings.fromNorth,
          textAlign: TextAlign.center,
          style: AppTextStyles.body.copyWith(color: c.ink2),
        ),
        const SizedBox(height: AppSpace.xxl),
        Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.xl,
            vertical: AppSpace.md,
          ),
          decoration: BoxDecoration(
            color: c.s2,
            borderRadius: BorderRadius.circular(AppRadius.row),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpace.md,
            children: [
              Icon(AppIcons.compass, color: c.goldText),
              Flexible(
                child: Text(
                  note,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title.copyWith(color: c.goldText),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
