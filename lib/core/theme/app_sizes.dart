/// ===================================================================
///  SIZES — 4 dp grid, corner radii and icon sizes (design/DESIGN.md).
/// ===================================================================
library;

abstract final class AppSpace {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16; // group margin
  static const double xl = 20;
  static const double xxl = 24; // screen margin
  static const double xxxl = 32;
  static const double huge = 40;
}

abstract final class AppRadius {
  static const double field = 8;
  static const double chip = 10;
  static const double icon = 14; // list leading icon box
  static const double row = 18; // active row
  static const double group = 24;
  static const double sheet = 28; // reading bar (top corners)
  static const double pill = 26; // buttons
}

abstract final class AppIconSize {
  static const double sm = 18;
  static const double md = 24;
}

abstract final class AppHeights {
  static const double button = 52;
  static const double listTile = 72;
  static const double timetableRow = 64;
  static const double chip = 36;
  static const double touch = 48; // minimum touch target
}
