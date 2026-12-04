import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/theme_context.dart';
import '../../core/widgets/app_icon.dart';
import '../athkar/athkar_screen.dart';
import '../home/home_screen.dart';
import '../prayer/prayer_times_screen.dart';
import '../profile/profile_screen.dart';
import '../stories/stories_screen.dart';

/// The 5 tabs with the Material 3 NavigationBar at the bottom.
/// IndexedStack keeps each tab's state when switching.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _goToTab(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onOpenTab: _goToTab),
      const PrayerTimesScreen(),
      const AthkarScreen(),
      const StoriesScreen(),
      const ProfileScreen(),
    ];

    final c = context.colors;
    return Scaffold(
      extendBody: true, // pages scroll under the glass bar
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
              ),
            ),
            child: NavigationBar(
              backgroundColor: c.s2.withValues(alpha: 0.55),
              selectedIndex: _index,
              onDestinationSelected: _goToTab,
              destinations: const [
                NavigationDestination(
                  icon: Icon(AppIcons.home),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: AppStrings.tabHome,
                ),
                NavigationDestination(
                  icon: SvgIcon(AppIcons.prayer),
                  label: AppStrings.tabPrayer,
                ),
                NavigationDestination(
                  icon: SvgIcon(AppIcons.tasbih),
                  label: AppStrings.tabAthkar,
                ),
                NavigationDestination(
                  icon: Icon(AppIcons.stories),
                  selectedIcon: Icon(Icons.menu_book_rounded),
                  label: AppStrings.tabStories,
                ),
                NavigationDestination(
                  icon: Icon(AppIcons.profile),
                  selectedIcon: Icon(Icons.person_rounded),
                  label: AppStrings.tabProfile,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Tab numbers, to open a tab from another page.
abstract final class MainTab {
  static const home = 0;
  static const prayer = 1;
  static const athkar = 2;
  static const stories = 3;
  static const profile = 4;
}
