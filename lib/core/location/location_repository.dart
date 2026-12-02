import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_config.dart';
import '../network/api_client.dart';
import 'app_location.dart';

/// The user's city, from the GPS.
///
///  - [current] starts with the last saved city (or the default one).
///  - [updateFromGps] asks the GPS, finds the city name and saves it.
///
/// Pages listen to [current] to update when the city changes.
class LocationRepository {
  LocationRepository(this._api);

  final ApiClient _api;
  final current = ValueNotifier(AppConfig.defaultLocation);

  static const _storageKey = 'user_location';

  /// True when the city really comes from the GPS (not the default one).
  bool get hasGpsLocation => _fromGps;
  bool _fromGps = false;

  /// Reads the last saved city (call once at start).
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storageKey);
    if (saved == null) return;
    current.value = AppLocation.fromJson(jsonDecode(saved));
    _fromGps = true;
  }

  /// At start: ask the first time, then refresh silently if allowed.
  Future<void> refreshOnStart() async {
    try {
      final permission = await Geolocator.checkPermission();
      final allowed =
          permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse;
      if (allowed || !_fromGps) await updateFromGps();
    } catch (error) {
      debugPrint('Location not updated: $error');
    }
  }

  /// Asks the GPS for the position. Throws [ApiException] with an
  /// Arabic message when it is not possible.
  Future<AppLocation> updateFromGps() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const ApiException('شغّل خدمة الموقع (GPS) ثم حاول مرة أخرى.');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const ApiException(
        'لم يتم السماح بالموقع. يمكنك السماح به من إعدادات الهاتف.',
      );
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low, // city level is enough
        timeLimit: Duration(seconds: 20),
      ),
    );

    final place = await _placeName(position.latitude, position.longitude);
    current.value = place;
    _fromGps = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(place.toJson()));
    return place;
  }

  /// Coordinates → "صفاقس، تونس" (free reverse geocoding API).
  Future<AppLocation> _placeName(double latitude, double longitude) async {
    var city = 'موقعي';
    var country = '';
    try {
      final json = await _api.getJson(
        '${ApiUrls.reverseGeocode}?latitude=$latitude'
        '&longitude=$longitude&localityLanguage=ar',
      );
      final name = '${json['city'] ?? ''}'.trim();
      final locality = '${json['locality'] ?? ''}'.trim();
      city = name.isNotEmpty ? name : (locality.isNotEmpty ? locality : city);
      country = '${json['countryName'] ?? ''}'.trim();
    } catch (_) {
      // No name: keep "موقعي", the coordinates are what matter.
    }
    return AppLocation(
      city: city,
      country: country,
      latitude: latitude,
      longitude: longitude,
    );
  }
}
