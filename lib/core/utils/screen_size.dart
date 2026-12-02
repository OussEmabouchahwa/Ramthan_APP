import 'package:flutter/widgets.dart';

/// ===================================================================
///  SCREEN SIZE — one helper to know how big the screen is.
///
///  Usage in any widget:
///    final screen = context.screen;
///    if (screen.isTablet) { ... }
///    SizedBox(width: screen.scale(300))   // 300 on the Figma phone
///
///  The Figma design is made for a 390 x 844 phone. `scale()` grows or
///  shrinks a Figma size so it looks the same on smaller/bigger phones.
/// ===================================================================
class ScreenSize {
  ScreenSize._(this.size, this.padding);

  /// Reads the screen size from the context.
  factory ScreenSize.of(BuildContext context) {
    final media = MediaQuery.of(context);
    return ScreenSize._(media.size, media.padding);
  }

  /// Size of the Figma frame.
  static const designWidth = 390.0;
  static const designHeight = 844.0;

  /// Breakpoints.
  static const smallPhoneMaxWidth = 360.0;
  static const tabletMinWidth = 600.0;

  /// On big screens the content stops growing at this width.
  static const maxContentWidth = 560.0;

  final Size size;

  /// Space taken by the system (status bar on top, home bar at bottom).
  final EdgeInsets padding;

  double get width => size.width;
  double get height => size.height;

  bool get isSmallPhone => width < smallPhoneMaxWidth;
  bool get isTablet => width >= tabletMinWidth;
  bool get isPhone => !isTablet;
  bool get isLandscape => width > height;

  /// Width really used by the content (limited on tablets).
  double get contentWidth => width > maxContentWidth ? maxContentWidth : width;

  /// Converts a Figma size to this screen.
  /// Example: on a 360px wide phone, scale(300) ≈ 277.
  /// The factor is clamped so things never get too small or too big.
  double scale(double figmaValue) {
    final factor = (contentWidth / designWidth).clamp(0.85, 1.2);
    return figmaValue * factor;
  }

  /// Left/right page padding: 20 on phones (like Figma), more on tablets.
  double get pagePadding => isTablet ? 32 : 20;
}

/// Shortcut: `context.screen`.
extension ScreenSizeContext on BuildContext {
  ScreenSize get screen => ScreenSize.of(this);
}
