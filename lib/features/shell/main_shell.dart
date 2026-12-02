import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../athkar/athkar_screen.dart';
import '../home/home_screen.dart';
import '../prayer/prayer_times_screen.dart';
import '../profile/profile_screen.dart';
import '../stories/stories_screen.dart';
import 'widgets/app_tab_bar.dart';

/// The main screen after login: 5 tabs + the bottom bar.
/// The first tab is on the right (Arabic order).
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _tabs = [
    TabItemData(icon: AppIcons.home, label: AppStrings.tabHome),
    TabItemData(icon: AppIcons.clock, label: AppStrings.tabPrayer),
    TabItemData(icon: AppIcons.tasbih, label: AppStrings.tabAthkar),
    TabItemData(icon: AppIcons.book, label: AppStrings.tabStories),
    TabItemData(icon: AppIcons.user, label: AppStrings.tabProfile),
  ];

  void _goToTab(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    // Same order as _tabs.
    final pages = [
      HomeScreen(onOpenTab: _goToTab),
      const PrayerTimesScreen(),
      const AthkarScreen(),
      const StoriesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      // IndexedStack keeps each tab alive (scroll position, state…).
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: AppTabBar(
        items: _tabs,
        currentIndex: _index,
        onTap: _goToTab,
      ),
    );
  }
}

/// Tab numbers, so other pages can open a tab by name.
abstract final class MainTab {
  static const home = 0;
  static const prayer = 1;
  static const athkar = 2;
  static const stories = 3;
  static const profile = 4;
}
