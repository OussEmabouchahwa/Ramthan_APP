import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../../core/location/location_repository.dart';
import '../../../core/utils/formatters.dart';
import 'prayer.dart';
import 'prayer_repository.dart';

/// What the user chose for the adhan alerts.
class AdhanSettings {
  const AdhanSettings({this.enabled = true, this.mutedPrayers = const {}});

  /// Main switch (profile page).
  final bool enabled;

  /// Prayers with the bell turned off (prayer page), by name.
  final Set<String> mutedPrayers;

  bool isOn(Prayer prayer) =>
      enabled && prayer.isPrayer && !mutedPrayers.contains(prayer.name);
}

/// Adhan notifications at each prayer time, for the next [_days] days.
///
/// Phones only (Android / iOS). On the web every method does nothing.
/// Call [reschedule] when the city or the settings change.
class AdhanNotifications {
  AdhanNotifications(this._prayers, this._location);

  final PrayerRepository _prayers;
  final LocationRepository _location;
  final _plugin = FlutterLocalNotificationsPlugin();

  final settings = ValueNotifier(const AdhanSettings());

  /// iOS keeps max 64 waiting notifications → 7 days x 5 prayers = 35.
  static const _days = 7;
  static const _enabledKey = 'adhan_enabled';
  static const _mutedKey = 'adhan_muted';
  static const _askedKey = 'adhan_permission_asked';

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'adhan',
      'الأذان',
      channelDescription: 'تنبيه عند دخول وقت كل صلاة',
      importance: Importance.max,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(presentSound: true),
  );

  bool _ready = false;

  bool get _supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// Reads the saved settings and prepares the plugin (call once at start).
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    settings.value = AdhanSettings(
      enabled: prefs.getBool(_enabledKey) ?? true,
      mutedPrayers: (prefs.getStringList(_mutedKey) ?? []).toSet(),
    );
    if (!_supported) return;

    try {
      tz_data.initializeTimeZones();
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));

      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestSoundPermission: false,
            requestBadgePermission: false,
          ),
        ),
      );
      _ready = true;
    } catch (error) {
      debugPrint('Notifications are off: $error');
    }
  }

  /// Main switch on/off.
  Future<void> setEnabled(bool enabled) async {
    settings.value = AdhanSettings(
      enabled: enabled,
      mutedPrayers: settings.value.mutedPrayers,
    );
    await _saveAndReschedule();
  }

  /// Bell of one prayer on/off.
  Future<void> togglePrayer(Prayer prayer) async {
    final muted = {...settings.value.mutedPrayers};
    if (!muted.remove(prayer.name)) muted.add(prayer.name);
    settings.value = AdhanSettings(
      enabled: settings.value.enabled,
      mutedPrayers: muted,
    );
    await _saveAndReschedule();
  }

  /// Cancels everything and schedules the next [_days] days again.
  /// The permission is asked the first time, or when [askPermission] is
  /// true (the user just turned an alert on).
  Future<void> reschedule({bool askPermission = false}) async {
    if (!_supported || !_ready) return;
    try {
      await _plugin.cancelAll();
      if (!settings.value.enabled) return;

      final prefs = await SharedPreferences.getInstance();
      if (askPermission || !(prefs.getBool(_askedKey) ?? false)) {
        await prefs.setBool(_askedKey, true);
        if (!await _askPermission()) return;
      }

      final now = DateTime.now();
      for (var d = 0; d < _days; d++) {
        final day = await _prayers.fetchDay(now.add(Duration(days: d)));
        for (var i = 0; i < day.prayers.length; i++) {
          final prayer = day.prayers[i];
          if (!settings.value.isOn(prayer) || prayer.time.isBefore(now)) {
            continue;
          }
          await _schedule(id: d * 10 + i, prayer: prayer);
        }
      }
    } catch (error) {
      debugPrint('Adhan not scheduled: $error');
    }
  }

  // ----------------------------------------------------------------

  Future<void> _schedule({required int id, required Prayer prayer}) async {
    final city = _location.current.value.city;
    final when = tz.TZDateTime.from(prayer.time, tz.local);
    Future<void> schedule(AndroidScheduleMode mode) => _plugin.zonedSchedule(
      id: id,
      title: 'حان الآن موعد أذان ${prayer.name}',
      body: '$city · ${formatClock(prayer.time)}',
      scheduledDate: when,
      notificationDetails: _details,
      androidScheduleMode: mode,
    );

    try {
      await schedule(AndroidScheduleMode.exactAllowWhileIdle);
    } catch (_) {
      // No "exact alarm" permission → a few minutes late is still useful.
      await schedule(AndroidScheduleMode.inexactAllowWhileIdle);
    }
  }

  /// Asks to show notifications (Android 13+ / iOS). True if allowed.
  Future<bool> _askPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      final allowed = await android.requestNotificationsPermission() ?? true;
      // "Alarms & reminders" (Android 12+): opens a settings page, so
      // only when it is really missing.
      if (allowed && !(await android.canScheduleExactNotifications() ?? true)) {
        await android.requestExactAlarmsPermission();
      }
      return allowed;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(alert: true, sound: true) ?? false;
  }

  Future<void> _saveAndReschedule() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, settings.value.enabled);
    await prefs.setStringList(_mutedKey, settings.value.mutedPrayers.toList());
    await reschedule(askPermission: settings.value.enabled);
  }
}
