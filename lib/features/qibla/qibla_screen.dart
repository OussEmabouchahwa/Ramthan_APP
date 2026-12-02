import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/messages.dart';
import '../../core/utils/screen_size.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/stat_tile.dart';
import '../../core/widgets/top_bars.dart';
import 'data/qibla_info.dart';
import 'widgets/live_qibla_compass.dart';
import 'widgets/qibla_tip.dart';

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
    return Scaffold(
      body: AppPage(
        header: const CompactTopBar(title: QiblaStrings.title),
        children: [
          // New city → load the direction again.
          ValueListenableBuilder(
            valueListenable: locationRepository.current,
            builder: (context, place, _) => AsyncView<QiblaInfo>(
              key: ValueKey(place.key),
              load: qiblaRepository.fetch,
              builder: (context, info) => _QiblaContent(info: info),
            ),
          ),
          AppButton(
            label: QiblaStrings.useMyLocation,
            icon: AppIcons.pin,
            variant: AppButtonVariant.secondary,
            size: AppButtonSize.medium,
            onPressed: () => _useMyLocation(context),
          ),
        ],
      ),
    );
  }
}

class _QiblaContent extends StatelessWidget {
  const _QiblaContent({required this.info});

  final QiblaInfo info;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final screen = context.screen;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.xl,
      children: [
        const SizedBox(height: AppSpace.xs),
        // 300 on the Figma phone, adapted to this screen.
        LiveQiblaCompass(bearing: info.bearing, size: screen.scale(300)),
        Column(
          children: [
            Text(
              '${info.bearing.round()}°',
              style: AppTextStyles.countdown.copyWith(color: c.textBrand),
            ),
            Text(
              QiblaStrings.fromNorth,
              style: AppTextStyles.body.copyWith(color: c.textSecondary),
            ),
          ],
        ),
        StatRow(
          tiles: [
            StatTile(value: info.city, label: QiblaStrings.city),
            StatTile(
              value: '${formatNumber(info.distanceKm)} ${QiblaStrings.km}',
              label: QiblaStrings.distance,
            ),
          ],
        ),
        const QiblaTip(),
      ],
    );
  }
}
