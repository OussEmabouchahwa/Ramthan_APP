import 'package:flutter/material.dart';

/// ===================================================================
///  TYPOGRAPHY — design system « Kairouan » (sizes in sp).
///
///  Reem Kufi  → display, headlines, wordmark
///  Readex Pro → titles, body, labels (UI)
///  Amiri      → sacred text (Quran, hadith, athkar, stories)
///
///  Styles have NO color: the theme / widget gives it.
///  Fonts are bundled in assets/fonts (the app works offline).
/// ===================================================================
abstract final class AppFonts {
  static const ui = 'Readex Pro';
  static const kufi = 'Reem Kufi';
  static const sacred = 'Amiri';
}

abstract final class AppTextStyles {
  static const _tabular = [FontFeature.tabularFigures()];

  static TextStyle _s(
    String family,
    double size,
    double height, [
    FontWeight weight = FontWeight.w400,
  ]) => TextStyle(
    fontFamily: family,
    fontSize: size,
    height: height,
    fontWeight: weight,
  );

  // ---- Kufi ----
  /// Countdown (00:33:52).
  static final display = _s(
    AppFonts.kufi,
    68,
    1.05,
    FontWeight.w500,
  ).copyWith(fontFeatures: _tabular);

  /// Qibla degree, counter number.
  static final displaySmall = _s(
    AppFonts.kufi,
    56,
    1.1,
    FontWeight.w500,
  ).copyWith(fontFeatures: _tabular);

  /// Prayer name (home), chapter title.
  static final headlineLarge = _s(AppFonts.kufi, 30, 1.2, FontWeight.w500);

  /// Screen titles (app bar).
  static final headline = _s(AppFonts.kufi, 24, 1.2, FontWeight.w500);

  /// Times in the timetable, stat values.
  static final time = _s(
    AppFonts.kufi,
    24,
    1.2,
    FontWeight.w500,
  ).copyWith(fontFeatures: _tabular);

  /// « سكينة » in the app bar (login uses [wordmarkLarge]).
  static final wordmark = _s(AppFonts.kufi, 28, 1.1, FontWeight.w600);
  static final wordmarkLarge = _s(AppFonts.kufi, 64, 1.1, FontWeight.w600);

  // ---- Readex Pro ----
  static final titleLarge = _s(AppFonts.ui, 22, 1.3, FontWeight.w500);
  static final title = _s(AppFonts.ui, 16, 1.35, FontWeight.w500);
  static final body = _s(AppFonts.ui, 15, 1.5);
  static final bodySmall = _s(AppFonts.ui, 13, 1.4);
  static final label = _s(AppFonts.ui, 14, 1.3, FontWeight.w500);
  static final labelSmall = _s(AppFonts.ui, 12, 1.3, FontWeight.w500);
  static final caption = _s(AppFonts.ui, 12, 1.4);

  /// Western digits, tabular (times, counts).
  static TextStyle tabular(TextStyle s) => s.copyWith(fontFeatures: _tabular);

  // ---- Amiri (sacred) ----
  /// Dhikr in progress.
  static final sacredLarge = _s(AppFonts.sacred, 46, 1.6);

  /// Quran verse (gold).
  static final verse = _s(AppFonts.sacred, 26, 1.85);

  /// Hadith, stories, athkar text.
  static final sacred = _s(AppFonts.sacred, 21, 1.8);
}
