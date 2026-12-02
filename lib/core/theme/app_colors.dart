import 'package:flutter/material.dart';

/// ===================================================================
///  COLORS — every color of the app lives in this file, nowhere else.
///
///  1) [AppPalette] : raw colors ("Primitives" in Figma).
///  2) [AppColors]  : colors by meaning (background, text, border…),
///                    with a Light and a Dark version.
///
///  To change a color in the whole app → change it here only.
///  In widgets we read them with `context.colors.brand`
///  (see theme_context.dart).
/// ===================================================================

/// Raw colors from the "Foundations" page in Figma.
abstract final class AppPalette {
  // Green
  static const green50 = Color(0xFFEEF3EF);
  static const green100 = Color(0xFFD6E3DB);
  static const green300 = Color(0xFF8FB3A2);
  static const green500 = Color(0xFF2F6B58);
  static const green700 = Color(0xFF164A3D);
  static const green800 = Color(0xFF0E3B33);
  static const green900 = Color(0xFF0A2A24);

  // Sand
  static const sand50 = Color(0xFFFBF8F2);
  static const sand100 = Color(0xFFF5EFE3);
  static const sand200 = Color(0xFFECE3D1);
  static const sand300 = Color(0xFFDCCFB6);
  static const sand500 = Color(0xFFA3957B);
  static const sand700 = Color(0xFF6B6457);
  static const sand900 = Color(0xFF1F1C17);

  // Brass (gold)
  static const brass100 = Color(0xFFF4E8CF);
  static const brass300 = Color(0xFFE0C38A);
  static const brass500 = Color(0xFFB8893B);
  static const brass700 = Color(0xFF85621F);

  // Clay (red)
  static const clay500 = Color(0xFFB4573E);

  // Night (dark mode)
  static const night600 = Color(0xFF2A3833);
  static const night700 = Color(0xFF1E2925);
  static const night800 = Color(0xFF151D1A);
  static const night900 = Color(0xFF0E1412);

  static const white = Color(0xFFFFFFFF);
}

/// Semantic colors. Same names as the Figma variables (Color/…).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.canvas,
    required this.surface,
    required this.surfaceAlt,
    required this.brand,
    required this.brandSubtle,
    required this.accent,
    required this.accentSubtle,
    required this.textPrimary,
    required this.textSecondary,
    required this.textOnBrand,
    required this.textBrand,
    required this.textAccent,
    required this.textDanger,
    required this.borderDefault,
    required this.borderSubtle,
    required this.borderBrand,
    required this.shadow,
  });

  // ---- Backgrounds ----
  final Color canvas; // page background
  final Color surface; // cards
  final Color surfaceAlt; // progress track, finished card
  final Color brand; // dark green
  final Color brandSubtle; // light green (icon boxes, badges)
  final Color accent; // gold
  final Color accentSubtle; // light gold (hadith card, verse box)

  // ---- Text & icons ----
  final Color textPrimary;
  final Color textSecondary;
  final Color textOnBrand; // text on top of `brand`
  final Color textBrand;
  final Color textAccent;
  final Color textDanger;

  // ---- Borders ----
  final Color borderDefault;
  final Color borderSubtle;
  final Color borderBrand;

  // ---- Effects ----
  final Color shadow; // shadow color (Elevation/Soft)

  /// Light mode — exactly the Figma design.
  static const light = AppColors(
    canvas: AppPalette.sand100,
    surface: AppPalette.sand50,
    surfaceAlt: AppPalette.sand200,
    brand: AppPalette.green800,
    brandSubtle: AppPalette.green50,
    accent: AppPalette.brass500,
    accentSubtle: AppPalette.brass100,
    textPrimary: AppPalette.sand900,
    textSecondary: AppPalette.sand700,
    textOnBrand: AppPalette.sand50,
    textBrand: AppPalette.green800,
    textAccent: AppPalette.brass700,
    textDanger: AppPalette.clay500,
    borderDefault: AppPalette.sand300,
    borderSubtle: AppPalette.sand200,
    borderBrand: AppPalette.green800,
    shadow: Color(0xFF0F2921),
  );

  /// Dark mode — based on the "Theme Dark" variables in Figma.
  static const dark = AppColors(
    canvas: Color(0xFF121714),
    surface: Color(0xFF1A211D),
    surfaceAlt: Color(0xFF242C27),
    brand: Color(0xFF234A40),
    brandSubtle: Color(0xFF1F2E28),
    accent: Color(0xFFD4AF5F),
    accentSubtle: Color(0xFF33291A),
    textPrimary: Color(0xFFEEE9DA),
    textSecondary: Color(0xFFA3A99D),
    textOnBrand: Color(0xFFF1ECDD),
    textBrand: Color(0xFF8FBFA9),
    textAccent: Color(0xFFD4AF5F),
    textDanger: Color(0xFFE08A70),
    borderDefault: Color(0xFF2B342E),
    borderSubtle: Color(0xFF222A25),
    borderBrand: Color(0xFF8FBFA9),
    shadow: Color(0xFF000000),
  );

  @override
  AppColors copyWith({Color? brand, Color? accent}) {
    // Kept simple: only the two main colors can be overridden.
    return AppColors(
      canvas: canvas,
      surface: surface,
      surfaceAlt: surfaceAlt,
      brand: brand ?? this.brand,
      brandSubtle: brandSubtle,
      accent: accent ?? this.accent,
      accentSubtle: accentSubtle,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      textOnBrand: textOnBrand,
      textBrand: textBrand,
      textAccent: textAccent,
      textDanger: textDanger,
      borderDefault: borderDefault,
      borderSubtle: borderSubtle,
      borderBrand: borderBrand,
      shadow: shadow,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    // Smooth animation when switching Light <-> Dark.
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      canvas: mix(canvas, other.canvas),
      surface: mix(surface, other.surface),
      surfaceAlt: mix(surfaceAlt, other.surfaceAlt),
      brand: mix(brand, other.brand),
      brandSubtle: mix(brandSubtle, other.brandSubtle),
      accent: mix(accent, other.accent),
      accentSubtle: mix(accentSubtle, other.accentSubtle),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      textOnBrand: mix(textOnBrand, other.textOnBrand),
      textBrand: mix(textBrand, other.textBrand),
      textAccent: mix(textAccent, other.textAccent),
      textDanger: mix(textDanger, other.textDanger),
      borderDefault: mix(borderDefault, other.borderDefault),
      borderSubtle: mix(borderSubtle, other.borderSubtle),
      borderBrand: mix(borderBrand, other.borderBrand),
      shadow: mix(shadow, other.shadow),
    );
  }
}
