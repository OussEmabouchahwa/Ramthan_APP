import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The theme choice for the whole app: System (default), Light or Dark.
/// The profile page changes it, app.dart listens to it, and the choice
/// is saved on the phone.
///
///   themeController.setMode(ThemeMode.dark);
final themeController = ThemeController();

class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController() : super(ThemeMode.system);

  static const _storageKey = 'theme_mode';
  static const _oldKey = 'dark_mode'; // older versions saved a bool

  /// Reads the saved choice (call once at start).
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storageKey);
    if (saved != null) {
      value = ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
    } else if (prefs.getBool(_oldKey) == true) {
      value = ThemeMode.dark; // keep the dark choice of older versions
    }
  }

  Future<void> setMode(ThemeMode mode) async {
    value = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, mode.name);
  }
}
