/// One line of the prayer times list.
class Prayer {
  const Prayer({
    required this.name,
    required this.time,
    required this.icon,
    this.isPrayer = true,
    this.alertOn = true,
  });

  final String name;
  final DateTime time;
  final String icon;

  /// false for الشروق (sunrise is shown but it is not a prayer).
  final bool isPrayer;

  /// Adhan notification on/off.
  final bool alertOn;

  Prayer copyWith({bool? alertOn}) => Prayer(
    name: name,
    time: time,
    icon: icon,
    isPrayer: isPrayer,
    alertOn: alertOn ?? this.alertOn,
  );
}

/// All the times of one day + its Hijri date.
class PrayerDay {
  const PrayerDay({required this.prayers, required this.hijriDate});

  final List<Prayer> prayers;

  /// "21 جمادى الآخرة 1448"
  final String hijriDate;
}

/// Where a prayer is compared to "now".
enum PrayerStatus { passed, next, upcoming }
