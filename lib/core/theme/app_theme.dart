import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Builds Flutter's ThemeData from our colors and fonts.
/// No new values here: everything comes from app_colors.dart
/// and app_text_styles.dart.
abstract final class AppTheme {
  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: c.canvas,
      colorScheme: ColorScheme.fromSeed(
        seedColor: c.brand,
        brightness: brightness,
        primary: c.brand,
        surface: c.surface,
        error: c.textDanger,
      ),
      // Default text: UI font + textPrimary color.
      textTheme: TextTheme(
        bodyMedium: AppTextStyles.body.copyWith(color: c.textPrimary),
      ),
      // Register our colors so widgets can use `context.colors`.
      extensions: [c],
    );
  }
}
