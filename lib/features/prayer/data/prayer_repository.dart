import '../../../core/constants/app_config.dart';
import '../../../core/location/location_repository.dart';
import '../../../core/network/api_client.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/utils/formatters.dart';
import 'prayer.dart';

/// Gives the prayer times for the user's city, from the Aladhan API.
class PrayerRepository {
  PrayerRepository(this._api, this._location);

  final ApiClient _api;
  final LocationRepository _location;

  /// The 6 lines we show, in order: (API key, Arabic name, icon, isPrayer).
  static const _lines = [
    ('Fajr', 'الفجر', AppIcons.moon, true),
    ('Sunrise', 'الشروق', AppIcons.sunrise, false),
    ('Dhuhr', 'الظهر', AppIcons.sun, true),
    ('Asr', 'العصر', AppIcons.sun, true),
    ('Maghrib', 'المغرب', AppIcons.sunrise, true),
    ('Isha', 'العشاء', AppIcons.moon, true),
  ];

  /// Days already downloaded while the app is open (no need to ask twice).
  final _days = <String, PrayerDay>{};

  /// The times of [day] (from memory, or downloaded).
  Future<PrayerDay> fetchDay(DateTime day) async {
    // Same day in another city = other times → the city is in the key.
    final key = '${_location.current.value.key}|${formatDateKey(day)}';
    return _days[key] ??= await _download(day);
  }

  Future<PrayerDay> _download(DateTime day) async {
    final place = _location.current.value;
    final date = '${twoDigits(day.day)}-${twoDigits(day.month)}-${day.year}';
    final url =
        '${ApiUrls.aladhan}/timings/$date'
        '?latitude=${place.latitude}&longitude=${place.longitude}'
        '&method=${AppConfig.prayerMethod}';

    final json = await _api.getJson(url);
    final data = json['data'] as Map<String, dynamic>;
    final timings = data['timings'] as Map<String, dynamic>;
    final hijri = data['date']['hijri'] as Map<String, dynamic>;

    final prayers = [
      for (final (key, name, icon, isPrayer) in _lines)
        Prayer(
          name: name,
          time: _parseTime(day, timings[key] as String),
          icon: icon,
          isPrayer: isPrayer,
          alertOn: isPrayer,
        ),
    ];

    final hijriDate =
        '${int.parse(hijri['day'] as String)} '
        '${hijri['month']['ar']} ${hijri['year']}';

    return PrayerDay(prayers: prayers, hijriDate: hijriDate);
  }

  /// The next real prayer after [now] (looks at tomorrow after Isha).
  Future<Prayer> fetchNextPrayer(DateTime now) async {
    final today = await fetchDay(now);
    final next = findNextPrayer(today.prayers, now);
    if (next != null) return next;

    final tomorrow = await fetchDay(now.add(const Duration(days: 1)));
    return tomorrow.prayers.firstWhere((p) => p.isPrayer);
  }

  /// "05:37" or "05:37 (CET)" → DateTime on [day].
  static DateTime _parseTime(DateTime day, String text) {
    final parts = text.split(' ').first.split(':');
    return DateTime(
      day.year,
      day.month,
      day.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }
}

/// First prayer (not sunrise) after [now] in [prayers], or null.
Prayer? findNextPrayer(List<Prayer> prayers, DateTime now) {
  for (final prayer in prayers) {
    if (prayer.isPrayer && prayer.time.isAfter(now)) return prayer;
  }
  return null;
}

/// passed / next / upcoming for one line of the list.
PrayerStatus prayerStatus(Prayer prayer, Prayer? next, DateTime now) {
  if (next != null && prayer.time == next.time) return PrayerStatus.next;
  return prayer.time.isBefore(now)
      ? PrayerStatus.passed
      : PrayerStatus.upcoming;
}
