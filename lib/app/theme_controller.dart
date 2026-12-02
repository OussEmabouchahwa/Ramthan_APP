import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the current theme (light / dark) for the whole app.
/// The profile page switches it, app.dart listens to it.
/// The choice is saved on the phone, so it stays after a restart.
///
///   themeController.toggleDark(true);
final themeController = ThemeController();

class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController() : super(ThemeMode.light);

  static const _storageKey = 'dark_mode';

  bool get isDark => value == ThemeMode.dark;

  /// Reads the saved choice (call once at start).
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final dark = prefs.getBool(_storageKey) ?? false;
    value = dark ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggleDark(bool dark) async {
    value = dark ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_storageKey, dark);
  }
}
