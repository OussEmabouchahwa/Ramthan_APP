import 'dart:async';

import 'package:flutter/material.dart';

import '../../../app/services.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/day_strip.dart';
import '../../prayer/data/prayer.dart';

/// Top of home: next prayer name and time, the live countdown, the city,
/// and the strip of the 5 prayers of the day. Tap opens the prayer tab.
class NextPrayerSection extends StatefulWidget {
  const NextPrayerSection({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  State<NextPrayerSection> createState() => _NextPrayerSectionState();
}

class _NextPrayerSectionState extends State<NextPrayerSection> {
  DateTime _now = DateTime.now();
  Timer? _timer;
  Prayer? _next; // null while loading
  List<Prayer> _today = const [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _load();
    locationRepository.current.addListener(_load); // new city → reload
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    locationRepository.current.removeListener(_load);
    super.dispose();
  }

  void _tick() {
    setState(() => _now = DateTime.now());
    final next = _next;
    if (next != null && !next.time.isAfter(_now)) _load(); // adhan passed
  }

  Future<void> _load() async {
    if (_loading) return;
    _loading = true;
    try {
      final now = DateTime.now();
      final next = await prayerRepository.fetchNextPrayer(now);
      final today = await prayerRepository.fetchDay(now);
      if (!mounted) return;
      setState(() {
        _next = next;
        _today = today.prayers.where((p) => p.isPrayer).toList();
      });
    } catch (_) {
      // Offline with no saved data: keep the placeholders.
    } finally {
      _loading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final next = _next;

    // Where "now" sits on the strip.
    var nextIndex = _today.indexWhere((p) => p.time == next?.time);
    if (nextIndex < 0) nextIndex = _today.length; // next is tomorrow
    var progress = 0.0;
    if (next != null && nextIndex > 0 && nextIndex < _today.length) {
      final from = _today[nextIndex - 1].time;
      final span = next.time.difference(from).inSeconds;
      progress = span <= 0 ? 0 : _now.difference(from).inSeconds / span;
    }

    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(AppRadius.group),
      child: Padding(
        padding: const EdgeInsets.only(top: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Inset(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    spacing: AppSpace.md,
                    children: [
                      Text(
                        next?.name ?? '…',
                        style: AppTextStyles.headlineLarge.copyWith(
                          color: c.ink,
                        ),
                      ),
                      Text(
                        next == null ? '--:--' : formatClock(next.time),
                        style: AppTextStyles.tabular(
                          AppTextStyles.headline,
                        ).copyWith(fontSize: 20, color: c.ink2),
                      ),
                    ],
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      next == null
                          ? '--:--:--'
                          : formatCountdown(next.time.difference(_now)),
                      textDirection: TextDirection.ltr,
                      style: AppTextStyles.display.copyWith(color: c.goldText),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    spacing: 6,
                    children: [
                      Icon(AppIcons.pin, size: AppIconSize.sm, color: c.ink2),
                      Flexible(
                        child: Text(
                          '${locationRepository.current.value.city} · '
                          '${AppConfig.prayerMethodName}',
                          style: AppTextStyles.body.copyWith(
                            fontSize: 14,
                            color: c.ink2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            if (_today.isNotEmpty)
              Inset(
                child: DayStrip(
                  stations: [
                    for (final p in _today)
                      (name: p.name, time: formatClock(p.time)),
                  ],
                  nextIndex: nextIndex,
                  progress: progress.clamp(0, 1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
