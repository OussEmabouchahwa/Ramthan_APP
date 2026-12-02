// ===================================================================
//  CONFIG — settings of the app in one place: location, APIs, method.
//  The city comes from the GPS; [AppConfig.defaultLocation] is used
//  until the user allows the location (or when it is not available).
// ===================================================================

import '../location/app_location.dart';

abstract final class AppConfig {
  /// City used before the GPS gives the real position.
  static const defaultLocation = AppLocation(
    city: 'صفاقس',
    country: 'تونس',
    latitude: 34.7406,
    longitude: 10.7603,
  );

  /// Prayer calculation method (Aladhan numbers): 3 = رابطة العالم الإسلامي.
  static const prayerMethod = 3;
  static const prayerMethodName = 'رابطة العالم الإسلامي';

  /// How long a network call can take before we give up.
  static const requestTimeout = Duration(seconds: 15);
}

/// Every API address used by the app.
abstract final class ApiUrls {
  // Prayer times + qibla — https://aladhan.com/prayer-times-api
  static const aladhan = 'https://api.aladhan.com/v1';

  // Quran — https://alquran.cloud/api
  static const quran = 'https://api.alquran.cloud/v1';

  // Hadith books — https://github.com/fawazahmed0/hadith-api
  static const hadith =
      'https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/editions';

  // City name from GPS coordinates — https://www.bigdatacloud.com (free, no key)
  static const reverseGeocode =
      'https://api.bigdatacloud.net/data/reverse-geocode-client';

  // Athkar (Hisn al-Muslim) — https://github.com/nawafalqari/azkar-api
  static const athkar =
      'https://raw.githubusercontent.com/nawafalqari/azkar-api/'
      '56df51279ab6eb86dc2f6202c7de26c8948331c1/azkar.json';
}
