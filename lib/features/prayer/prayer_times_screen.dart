import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_config.dart';
import '../../core/constants/app_strings.dart';
import '../../core/location/app_location.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/switcher_card.dart';
import '../../core/widgets/top_bars.dart';
import 'data/prayer.dart';
import 'data/prayer_repository.dart';
import 'widgets/prayer_row.dart';

/// 03 · مواقيت الصلاة
class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  DateTime _day = DateTime.now();

  void _changeDay(int days) {
    setState(() => _day = _day.add(Duration(days: days)));
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilds when the city changes (GPS).
    return ValueListenableBuilder(
      valueListenable: locationRepository.current,
      builder: (context, place, _) => _buildPage(context, place),
    );
  }

  Widget _buildPage(BuildContext context, AppLocation place) {
    final c = context.colors;

    return AppPage(
      header: LargeTopBar(
        title: PrayerStrings.title,
        subtitle: place.cityAndCountry,
      ),
      children: [
        AsyncView<PrayerDay>(
          // New day or new city → load again.
          key: ValueKey('${place.key}|${formatDateKey(_day)}'),
          load: () => prayerRepository.fetchDay(_day),
          builder: _buildDay,
        ),
        // Small note at the bottom.
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpace.md),
          child: Row(
            spacing: AppSpace.sm,
            children: [
              AppIcon(
                AppIcons.sliders,
                size: AppIconSize.sm,
                color: c.textSecondary,
              ),
              Expanded(
                child: Text(
                  '${PrayerStrings.method}: ${AppConfig.prayerMethodName}',
                  style: AppTextStyles.caption.copyWith(color: c.textSecondary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDay(BuildContext context, PrayerDay day) {
    final now = DateTime.now();
    final next = findNextPrayer(day.prayers, now);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.sm,
      children: [
        SwitcherCard(
          title: formatLongDate(_day),
          subtitle: day.hijriDate,
          onPrevious: () => _changeDay(-1),
          onNext: () => _changeDay(1),
        ),
        const SizedBox(height: AppSpace.xs),
        // Bells: saved choices of the adhan notifications.
        ValueListenableBuilder(
          valueListenable: adhanNotifications.settings,
          builder: (context, alerts, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpace.sm,
            children: [
              for (final prayer in day.prayers)
                PrayerRow(
                  prayer: prayer.copyWith(alertOn: alerts.isOn(prayer)),
                  status: prayerStatus(prayer, next, now),
                  onToggleAlert: () => adhanNotifications.togglePrayer(prayer),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
