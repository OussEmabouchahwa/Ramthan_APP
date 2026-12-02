import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';

/// Starts Firebase once, when the app opens.
///
/// If Firebase is not configured yet (no `flutterfire configure`),
/// the app still works: [isReady] stays false and everything is
/// saved on the phone only.
abstract final class FirebaseSetup {
  static bool isReady = false;

  static Future<void> init() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      isReady = true;
    } catch (error) {
      debugPrint('Firebase is off: $error');
    }
  }
}
