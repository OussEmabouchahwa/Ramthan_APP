import 'dart:math';

import '../../../core/constants/app_config.dart';
import '../../../core/location/location_repository.dart';
import '../../../core/network/api_client.dart';
import 'qibla_info.dart';

/// Qibla direction (Aladhan API) + distance to Mecca (computed here),
/// for the user's city.
class QiblaRepository {
  QiblaRepository(this._api, this._location);

  final ApiClient _api;
  final LocationRepository _location;

  /// The Kaaba position.
  static const _kaabaLatitude = 21.4225;
  static const _kaabaLongitude = 39.8262;

  Future<QiblaInfo> fetch() async {
    final place = _location.current.value;
    final json = await _api.getJson(
      '${ApiUrls.aladhan}/qibla/${place.latitude}/${place.longitude}',
      cacheOnly: true, // the direction from a place never changes
    );

    return QiblaInfo(
      city: place.city,
      bearing: (json['data']['direction'] as num).toDouble(),
      distanceKm: distanceToKaabaKm(place.latitude, place.longitude).round(),
    );
  }
}

/// Distance on the Earth surface (haversine formula), in km.
double distanceToKaabaKm(double latitude, double longitude) {
  const earthRadiusKm = 6371.0;
  double rad(double degrees) => degrees * pi / 180;

  final dLat = rad(QiblaRepository._kaabaLatitude - latitude);
  final dLng = rad(QiblaRepository._kaabaLongitude - longitude);
  final a =
      pow(sin(dLat / 2), 2) +
      cos(rad(latitude)) *
          cos(rad(QiblaRepository._kaabaLatitude)) *
          pow(sin(dLng / 2), 2);
  return earthRadiusKm * 2 * atan2(sqrt(a), sqrt(1 - a));
}
