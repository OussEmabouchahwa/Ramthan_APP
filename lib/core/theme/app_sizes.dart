import 'package:flutter/material.dart';

/// ===================================================================
///  SIZES — spacing, corner radius, shadows and icon sizes.
///  Same values as Figma (Dimension/space and Dimension/radius).
/// ===================================================================

/// Spacing (padding / gap).
abstract final class AppSpace {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;
}

/// Corner radius.
abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12; // buttons, fields, icon boxes
  static const double lg = 16; // small cards and rows
  static const double xl = 24; // big cards
  static const double xxl = 32; // login hero bottom corners
  static const double full = 999; // pill / circle
}

/// Icon sizes used in the design.
abstract final class AppIconSize {
  static const double xs = 14;
  static const double sm = 16;
  static const double md = 20; // default
  static const double lg = 22; // tab bar and icon boxes
  static const double xl = 24;
}

/// Fixed heights of components.
abstract final class AppHeights {
  static const double buttonLarge = 52;
  static const double buttonMedium = 40;
  static const double field = 52;
  static const double iconButton = 40;
  static const double chip = 36;
  static const double tabBar = 64;
  static const double progressBar = 6;
}

/// Shadows (Figma effect styles).
abstract final class AppShadows {
  /// Elevation/Soft: y=8, blur=24, spread=-6, 12% opacity.
  static List<BoxShadow> soft(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.12),
      offset: const Offset(0, 8),
      blurRadius: 24,
      spreadRadius: -6,
    ),
  ];
}
