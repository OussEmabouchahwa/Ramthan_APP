import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_config.dart';
import '../../core/constants/app_strings.dart';
import '../../core/location/app_location.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/messages.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/list_group.dart';
import '../../core/widgets/prayer_timetable.dart';
import 'data/prayer.dart';
import 'data/prayer_repository.dart';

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

  Future<void> _useGps() async {
    try {
      await locationRepository.updateFromGps();
      if (mounted) showMessage(context, ProfileStrings.locationUpdated);
    } catch (error) {
      if (mounted) showMessage(context, error.toString());
    }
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
    return AppPage(
      title: PrayerStrings.title,
      subtitle: place.cityAndCountry,
      actions: [
        IconButton(
          icon: const Icon(AppIcons.pin),
          tooltip: QiblaStrings.useMyLocation,
          onPressed: _useGps,
        ),
      ],
      children: [
        AsyncView<PrayerDay>(
          // New day or new city → load again.
          key: ValueKey('${place.key}|${formatDateKey(_day)}'),
          load: () => prayerRepository.fetchDay(_day),
          builder: _buildDay,
        ),
        const SizedBox(height: 16),
        const ListGroup(
          children: [
            ListTile(
              leading: ListLead(icon: Icon(AppIcons.tune)),
              title: Text(PrayerStrings.method),
              subtitle: Text(AppConfig.prayerMethodName),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDay(BuildContext context, PrayerDay day) {
    final c = context.colors;
    final now = DateTime.now();
    final prayers = day.prayers;

    // Only today has a "next" prayer; a past day is all done.
    var nextIndex = -1;
    var progress = 0.0;
    Prayer? next;
    if (DateUtils.isSameDay(_day, now)) {
      next = findNextPrayer(prayers, now);
      nextIndex = next == null ? prayers.length : prayers.indexOf(next);
      if (next != null && nextIndex > 0) {
        final from = prayers[nextIndex - 1].time;
        final span = next.time.difference(from).inSeconds;
        progress = span <= 0 ? 0 : now.difference(from).inSeconds / span;
      }
    } else if (_day.isBefore(now)) {
      nextIndex = prayers.length;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Day switcher.
        SizedBox(
          height: 56,
          child: Row(
            children: [
              IconButton(
                icon: const Icon(AppIcons.previous),
                onPressed: () => _changeDay(-1),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      formatDayMonth(_day),
                      style: AppTextStyles.title.copyWith(color: c.ink),
                    ),
                    Text(
                      day.hijriDate,
                      style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(AppIcons.next),
                onPressed: () => _changeDay(1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Bells: saved choices of the adhan notifications.
        ValueListenableBuilder(
          valueListenable: adhanNotifications.settings,
          builder: (context, alerts, _) => PrayerTimetable(
            nextIndex: nextIndex,
            progress: progress.clamp(0, 1),
            badge: next == null
                ? null
                : PrayerStrings.inMinutes(
                    (next.time.difference(now).inSeconds / 60).ceil(),
                  ),
            rows: [
              for (final p in prayers)
                TimetableRow(
                  name: p.name,
                  time: formatClock(p.time),
                  minor: !p.isPrayer,
                  alertOn: alerts.isOn(p),
                  onToggleAlert: p.isPrayer
                      ? () => adhanNotifications.togglePrayer(p)
                      : null,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
