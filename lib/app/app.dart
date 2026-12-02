import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../core/theme/app_theme.dart';
import 'routes.dart';
import 'theme_controller.dart';

/// Root widget: theme, right-to-left layout and pages.
class SakinaApp extends StatelessWidget {
  const SakinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds the app when the user switches dark mode.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          initialRoute: AppRoutes.initial,
          routes: AppRoutes.pages,
          // Arabic app: everything goes from right to left.
          builder: (context, child) =>
              Directionality(textDirection: TextDirection.rtl, child: child!),
        );
      },
    );
  }
}
