import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ===================================================================
///  TYPOGRAPHY — every font and text size lives here.
///
///  - Change the font of the whole app → edit [AppFonts].
///  - Change the size of a title        → edit the style in [AppTextStyles].
///
///  These styles have NO color: the widget gives the color
///  (default color = textPrimary, set in app_theme.dart).
///  Example:
///    Text('…', style: AppTextStyles.caption.copyWith(color: c.textSecondary))
/// ===================================================================

/// Font families (loaded with Google Fonts).
abstract final class AppFonts {
  /// Main UI font.
  static const ui = 'Readex Pro';

  /// Font for Quran verses, athkar and hadith.
  static const sacred = 'Amiri';

  /// Font for the app name (logo).
  static const brand = 'Reem Kufi';
}

/// Same text styles as Figma (Display / Heading / Body / …).
abstract final class AppTextStyles {
  /// Builds a TextStyle from font, size and line-height (in px, like Figma).
  static TextStyle _style(
    String family, {
    required double size,
    required double lineHeight,
    FontWeight weight = FontWeight.w400,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.getFont(
      family,
      fontSize: size,
      height: lineHeight / size, // Flutter wants a ratio, not px
      fontWeight: weight,
      letterSpacing: letterSpacing,
    );
  }

  // ---- Display ----
  /// Big countdown (00:33:52) and big numbers.
  static final countdown = _style(
    AppFonts.ui,
    size: 40,
    lineHeight: 48,
    weight: FontWeight.w600,
    letterSpacing: -0.4,
  );

  // ---- Headings ----
  static final h1 = _style(
    AppFonts.ui,
    size: 24,
    lineHeight: 32,
    weight: FontWeight.w600,
  );
  static final h2 = _style(
    AppFonts.ui,
    size: 18,
    lineHeight: 26,
    weight: FontWeight.w500,
  );

  // ---- Body ----
  static final body = _style(AppFonts.ui, size: 15, lineHeight: 24);
  static final bodyStrong = _style(
    AppFonts.ui,
    size: 15,
    lineHeight: 24,
    weight: FontWeight.w500,
  );

  // ---- Labels ----
  static final label = _style(
    AppFonts.ui,
    size: 13,
    lineHeight: 18,
    weight: FontWeight.w500,
  );
  static final labelSmall = _style(
    AppFonts.ui,
    size: 11,
    lineHeight: 14,
    weight: FontWeight.w500,
  );

  // ---- Caption ----
  static final caption = _style(AppFonts.ui, size: 12, lineHeight: 18);

  // ---- Sacred (verses, athkar, hadith) ----
  static final sacredLarge = _style(AppFonts.sacred, size: 26, lineHeight: 48);
  static final sacredBody = _style(AppFonts.sacred, size: 20, lineHeight: 36);

  // ---- Brand ----
  static final wordmark = _style(
    AppFonts.brand,
    size: 30,
    lineHeight: 36,
    weight: FontWeight.w700,
  );
}
