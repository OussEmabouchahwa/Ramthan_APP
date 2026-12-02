import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/services.dart';
import 'app/theme_controller.dart';
import 'core/firebase/firebase_setup.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Things saved on the phone (fast) — before the first screen.
  await FirebaseSetup.init();
  await themeController.load();
  await progressRepository.load();
  await locationRepository.load();
  await adhanNotifications.init();

  runApp(const SakinaApp());

  // Slower things (GPS, network) — after the first screen is shown.
  await locationRepository.refreshOnStart();
  await adhanNotifications.reschedule();
  // When the city changes, the adhan times change too.
  locationRepository.current.addListener(adhanNotifications.reschedule);
}
