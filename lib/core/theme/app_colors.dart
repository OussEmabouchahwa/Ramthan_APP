import 'package:flutter/material.dart';

/// ===================================================================
///  COLORS — design system « Kairouan » (design/DESIGN.md).
///
///  Indigo ground, gold ink. Two themes: dark « indigo », light « papier ».
///  Material roles live in the ColorScheme (app_theme.dart); the tokens
///  Material has no role for live here, read with `context.colors.x`.
///
///  Rule: gold is the only accent. No green, no gradient, no glow.
/// ===================================================================
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.ground,
    required this.s1,
    required this.s2,
    required this.s3,
    required this.line,
    required this.ink,
    required this.ink2,
    required this.ink3,
    required this.gold,
    required this.goldText,
    required this.gold2,
    required this.goldContainer,
    required this.onGold,
    required this.button,
    required this.onButton,
    required this.divider,
    required this.alert,
    required this.shadow,
  });

  final Color ground; // page background
  final Color s1; // list groups, compass face
  final Color s2; // nav bar, reading bar, counter button
  final Color s3; // active row, list icons
  final Color line; // separators, rails, empty dots
  final Color ink; // main text
  final Color ink2; // secondary text, inactive icons
  final Color ink3; // tertiary text, field borders
  final Color gold; // dots and gold shapes
  final Color goldText; // gold text and icons (countdown, links)
  final Color gold2; // Quran verses
  final Color goldContainer; // nav indicator, selected chip
  final Color onGold; // text on a gold shape
  final Color button; // filled button (gold in dark, indigo in light)
  final Color onButton;
  final Color divider; // lines between rows of a group
  final Color alert; // errors only
  final Color shadow;

  static const dark = AppColors(
    ground: Color(0xFF10163F),
    s1: Color(0xFF161E52),
    s2: Color(0xFF1B2560),
    s3: Color(0xFF24306F),
    line: Color(0xFF2C3A7E),
    ink: Color(0xFFF2EBD9),
    ink2: Color(0xFFAEB5D8),
    ink3: Color(0xFF7F88B8),
    gold: Color(0xFFD6AE55),
    goldText: Color(0xFFD6AE55),
    gold2: Color(0xFFEACF8E),
    goldContainer: Color(0x29D6AE55), // 16 %
    onGold: Color(0xFF121A47),
    button: Color(0xFFD6AE55),
    onButton: Color(0xFF121A47),
    divider: Color(0xB32E3A7E),
    alert: Color(0xFFE8806A),
    shadow: Color(0x73040618),
  );

  static const light = AppColors(
    ground: Color(0xFFF5F6FA),
    s1: Color(0xFFFFFFFF),
    s2: Color(0xFFECEEF6),
    s3: Color(0xFFE3E7F6),
    line: Color(0xFFD3D8EA),
    ink: Color(0xFF141B4D),
    ink2: Color(0xFF4C557F),
    ink3: Color(0xFF69719A),
    gold: Color(0xFFB38A2A),
    goldText: Color(0xFF86651A), // gold on light needs the darker tone
    gold2: Color(0xFF86651A),
    goldContainer: Color(0x26B38A2A), // 15 %
    onGold: Color(0xFFFFFFFF),
    button: Color(0xFF1E2A78), // gold lacks contrast on light: indigo
    onButton: Color(0xFFFFFFFF),
    divider: Color(0xFFE6E9F3),
    alert: Color(0xFFB9472F),
    shadow: Color(0x1F141B4D),
  );

  @override
  AppColors copyWith({Color? gold, Color? ground}) => AppColors(
    ground: ground ?? this.ground,
    s1: s1,
    s2: s2,
    s3: s3,
    line: line,
    ink: ink,
    ink2: ink2,
    ink3: ink3,
    gold: gold ?? this.gold,
    goldText: goldText,
    gold2: gold2,
    goldContainer: goldContainer,
    onGold: onGold,
    button: button,
    onButton: onButton,
    divider: divider,
    alert: alert,
    shadow: shadow,
  );

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color m(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      ground: m(ground, other.ground),
      s1: m(s1, other.s1),
      s2: m(s2, other.s2),
      s3: m(s3, other.s3),
      line: m(line, other.line),
      ink: m(ink, other.ink),
      ink2: m(ink2, other.ink2),
      ink3: m(ink3, other.ink3),
      gold: m(gold, other.gold),
      goldText: m(goldText, other.goldText),
      gold2: m(gold2, other.gold2),
      goldContainer: m(goldContainer, other.goldContainer),
      onGold: m(onGold, other.onGold),
      button: m(button, other.button),
      onButton: m(onButton, other.onButton),
      divider: m(divider, other.divider),
      alert: m(alert, other.alert),
      shadow: m(shadow, other.shadow),
    );
  }
}
