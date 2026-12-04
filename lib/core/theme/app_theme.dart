import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_sizes.dart';
import 'app_text_styles.dart';

/// Builds the Material 3 ThemeData from the « Kairouan » tokens.
/// Every M3 component (NavigationBar, buttons, fields, chips, ListTile)
/// is styled here, so screens use the plain components.
abstract final class AppTheme {
  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.button,
      onPrimary: c.onButton,
      primaryContainer: c.goldContainer,
      onPrimaryContainer: c.gold2,
      primaryFixedDim: c.gold2,
      secondary: c.gold,
      onSecondary: c.onGold,
      secondaryContainer: c.goldContainer,
      onSecondaryContainer: c.goldText,
      tertiary: c.gold2,
      onTertiary: c.onGold,
      error: c.alert,
      onError: c.onButton,
      surface: c.ground,
      onSurface: c.ink,
      onSurfaceVariant: c.ink2,
      surfaceContainerLowest: c.ground,
      surfaceContainerLow: c.s1,
      surfaceContainer: c.s2,
      surfaceContainerHigh: c.s3,
      surfaceContainerHighest: c.s3,
      outline: c.ink3,
      outlineVariant: c.line,
      shadow: c.shadow,
    );

    TextStyle ink(TextStyle s, [Color? color]) =>
        s.copyWith(color: color ?? c.ink);
    final pill = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.pill),
    );
    OutlineInputBorder field(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.ground,
      fontFamily: AppFonts.ui,
      textTheme: TextTheme(
        displayLarge: ink(AppTextStyles.display, c.goldText),
        displayMedium: ink(AppTextStyles.displaySmall),
        headlineLarge: ink(AppTextStyles.headlineLarge),
        headlineMedium: ink(AppTextStyles.headline),
        titleLarge: ink(AppTextStyles.titleLarge),
        titleMedium: ink(AppTextStyles.title),
        bodyLarge: ink(AppTextStyles.body),
        bodyMedium: ink(AppTextStyles.body),
        bodySmall: ink(AppTextStyles.bodySmall, c.ink2),
        labelLarge: ink(AppTextStyles.label),
        labelMedium: ink(AppTextStyles.labelSmall),
        labelSmall: ink(AppTextStyles.caption, c.ink3),
      ),
      iconTheme: IconThemeData(color: c.ink2, size: AppIconSize.md),
      dividerTheme: DividerThemeData(color: c.divider, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: c.ground,
        surfaceTintColor: Colors.transparent,
        foregroundColor: c.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 64,
        titleTextStyle: ink(AppTextStyles.headline),
        iconTheme: IconThemeData(color: c.ink),
        actionsIconTheme: IconThemeData(color: c.ink2),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.s2,
        surfaceTintColor: Colors.transparent,
        indicatorColor: c.goldContainer,
        height: 80,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => AppTextStyles.labelSmall.copyWith(
            color: s.contains(WidgetState.selected) ? c.ink : c.ink2,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: AppIconSize.md,
            color: s.contains(WidgetState.selected) ? c.goldText : c.ink2,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.button,
          foregroundColor: c.onButton,
          minimumSize: const Size(64, AppHeights.button),
          shape: pill,
          textStyle: AppTextStyles.title,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.ink,
          side: BorderSide(color: c.line),
          minimumSize: const Size(64, AppHeights.button),
          shape: pill,
          textStyle: AppTextStyles.title,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.goldText,
          minimumSize: const Size(48, AppHeights.touch),
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.md),
          textStyle: AppTextStyles.title,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: c.ink2,
          minimumSize: const Size(AppHeights.touch, AppHeights.touch),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.transparent,
        selectedColor: c.goldContainer,
        checkmarkColor: c.gold2,
        side: WidgetStateBorderSide.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? BorderSide.none
              : BorderSide(color: c.line),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.chip),
        ),
        // secondaryLabelStyle = the selected chip's label.
        labelStyle: AppTextStyles.label.copyWith(color: c.ink),
        secondaryLabelStyle: AppTextStyles.label.copyWith(color: c.gold2),
        iconTheme: IconThemeData(color: c.goldText, size: AppIconSize.sm),
      ),
      listTileTheme: ListTileThemeData(
        minTileHeight: AppHeights.listTile,
        contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 12),
        titleTextStyle: ink(AppTextStyles.title),
        subtitleTextStyle: ink(AppTextStyles.bodySmall, c.ink2),
        leadingAndTrailingTextStyle: ink(AppTextStyles.bodySmall, c.ink3),
        iconColor: c.ink3,
        horizontalTitleGap: 16,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: field(c.ink3),
        enabledBorder: field(c.ink3),
        focusedBorder: field(c.gold, 2),
        errorBorder: field(c.alert),
        focusedErrorBorder: field(c.alert, 2),
        labelStyle: AppTextStyles.bodySmall.copyWith(color: c.ink2),
        floatingLabelStyle: WidgetStateTextStyle.resolveWith(
          (s) => AppTextStyles.bodySmall.copyWith(
            color: s.contains(WidgetState.focused) ? c.goldText : c.ink2,
          ),
        ),
        prefixIconColor: c.ink2,
        suffixIconColor: c.ink2,
        errorStyle: AppTextStyles.caption.copyWith(color: c.alert),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.onGold : c.ink3,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.gold : c.s3,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.gold : c.line,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: c.goldContainer,
          selectedForegroundColor: c.gold2,
          foregroundColor: c.ink,
          side: BorderSide(color: c.line),
          textStyle: AppTextStyles.label,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: c.gold),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.s3,
        contentTextStyle: AppTextStyles.body.copyWith(color: c.ink),
        behavior: SnackBarBehavior.floating,
      ),
      dialogTheme: DialogThemeData(backgroundColor: c.s1),
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: c.s1),
      extensions: [c],
    );
  }
}
