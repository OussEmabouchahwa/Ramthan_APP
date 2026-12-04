import 'package:flutter/material.dart';

/// Every icon of the app. Material Symbols Rounded (built into Flutter),
/// plus two SVGs drawn for Sakina: the tasbih (prayer beads) and the
/// prayer star — shown with `SvgIcon`.
abstract final class AppIcons {
  // ---- SVG (assets/icons) ----
  static const tasbih = 'assets/icons/tasbih.svg';
  static const prayer = 'assets/icons/prayer.svg';
  static const mosqueArt = 'assets/icons/mosque.svg';

  // ---- Navigation ----
  static const home = Icons.home_outlined;
  static const stories = Icons.menu_book_outlined;
  static const profile = Icons.person_outline_rounded;

  // ---- Actions ----
  static const bell = Icons.notifications_none_rounded;
  static const bellOff = Icons.notifications_off_outlined;
  static const pin = Icons.location_on_outlined;
  static const myLocation = Icons.my_location_rounded;
  static const tune = Icons.tune_rounded;
  static const textSize = Icons.format_size_rounded;
  static const reset = Icons.refresh_rounded;
  static const next = Icons.chevron_left_rounded; // RTL: next is left
  static const previous = Icons.chevron_right_rounded;
  static const check = Icons.check_circle_outline_rounded;
  static const cloudDone = Icons.cloud_done_outlined;
  static const mail = Icons.mail_outline_rounded;
  static const eye = Icons.visibility_outlined;
  static const eyeOff = Icons.visibility_off_outlined;
  static const logout = Icons.logout_rounded;

  // ---- Content ----
  static const quran = Icons.auto_stories_outlined;
  static const hadith = Icons.format_quote_rounded;
  static const compass = Icons.explore_outlined;
  static const sun = Icons.light_mode_outlined;
  static const sunset = Icons.wb_twilight_rounded;
  static const moon = Icons.bedtime_outlined;
  static const mosque = Icons.mosque_outlined;
  static const palette = Icons.palette_outlined;
  static const city = Icons.location_city_rounded;
}
