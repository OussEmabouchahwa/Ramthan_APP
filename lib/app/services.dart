// ===================================================================
//  SERVICES — every repository is created ONCE here, and the pages
//  use these variables:
//
//    final surahs = await quranRepository.fetchSurahs();
// ===================================================================

import '../core/location/location_repository.dart';
import '../core/network/api_client.dart';
import '../features/athkar/data/athkar_repository.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/hadith/data/hadith_repository.dart';
import '../features/prayer/data/adhan_notifications.dart';
import '../features/prayer/data/prayer_repository.dart';
import '../features/profile/data/progress_repository.dart';
import '../features/qibla/data/qibla_repository.dart';
import '../features/quran/data/quran_repository.dart';
import '../features/stories/data/stories_repository.dart';

final apiClient = ApiClient();

// The user's city (GPS)
final locationRepository = LocationRepository(apiClient);

// Content from the internet
final prayerRepository = PrayerRepository(apiClient, locationRepository);
final qiblaRepository = QiblaRepository(apiClient, locationRepository);
final athkarRepository = AthkarRepository(apiClient);
final quranRepository = QuranRepository(apiClient);
final hadithRepository = HadithRepository(apiClient);

// Adhan notifications (phones only)
final adhanNotifications = AdhanNotifications(
  prayerRepository,
  locationRepository,
);

// Firebase
final authRepository = AuthRepository();
final progressRepository = ProgressRepository(authRepository);
final storiesRepository = StoriesRepository(); // Firestore, or the app copy
