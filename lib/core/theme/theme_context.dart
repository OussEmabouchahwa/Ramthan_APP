import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Shortcut to read our colors from any widget:
///   final c = context.colors;
///   Container(color: c.surface)
extension ThemeContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
