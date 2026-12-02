import 'dart:async';

import 'package:flutter/material.dart';

import '../../../app/services.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/ornament.dart';
import '../../prayer/data/prayer.dart';

/// Big green card: next prayer + live countdown (updates every second).
class NextPrayerCard extends StatefulWidget {
  const NextPrayerCard({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  State<NextPrayerCard> createState() => _NextPrayerCardState();
}

class _NextPrayerCardState extends State<NextPrayerCard> {
  DateTime _now = DateTime.now();
  Timer? _timer;

  Prayer? _next; // null while loading
  String _hijriDate = '';
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _load();
    // New city (GPS) → new times.
    locationRepository.current.addListener(_load);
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
    // The adhan time passed → look for the following prayer.
    final next = _next;
    if (next != null && !next.time.isAfter(_now)) _load();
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
        _hijriDate = today.hijriDate;
      });
    } catch (_) {
      // No internet and nothing saved: the card shows "--".
    } finally {
      _loading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final onBrand = c.textOnBrand;
    final next = _next;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: c.brand,
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: Stack(
          children: [
            // Decorative star, top-left (position from Figma).
            const Positioned(
              left: -90,
              top: -40,
              child: Ornament(size: 260, opacity: 0.3),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpace.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpace.xs,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          HomeStrings.nextPrayer,
                          style: AppTextStyles.label.copyWith(color: onBrand),
                        ),
                      ),
                      AppIcon(
                        AppIcons.pin,
                        size: AppIconSize.xs,
                        color: onBrand,
                      ),
                      const SizedBox(width: AppSpace.xs),
                      Text(
                        '${locationRepository.current.value.city} · '
                        '${next == null ? '--:--' : formatClock(next.time)}',
                        style: AppTextStyles.caption.copyWith(color: onBrand),
                      ),
                    ],
                  ),
                  Text(
                    next?.name ?? '…',
                    style: AppTextStyles.h1.copyWith(color: onBrand),
                  ),
                  Text(
                    next == null
                        ? '--:--:--'
                        : formatCountdown(next.time.difference(_now)),
                    style: AppTextStyles.countdown.copyWith(color: onBrand),
                  ),
                  Text(
                    '${HomeStrings.untilAdhan} · $_hijriDate',
                    style: AppTextStyles.caption.copyWith(color: onBrand),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
