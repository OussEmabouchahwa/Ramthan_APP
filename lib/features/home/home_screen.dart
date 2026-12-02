import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/icon_box.dart';
import '../hadith/data/hadith_models.dart';
import '../shell/main_shell.dart';
import '../stories/widgets/story_continue_card.dart';
import 'widgets/hadith_card.dart';
import 'widgets/home_header.dart';
import 'widgets/next_prayer_card.dart';
import 'widgets/shortcuts_row.dart';

/// 02 · الرئيسية
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenTab});

  /// Lets the home page switch to another tab (e.g. stories).
  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    void open(String route) => Navigator.of(context).pushNamed(route);

    final shortcuts = [
      Shortcut(
        icon: AppIcons.hadith,
        label: HomeStrings.shortcutHadith,
        tone: IconBoxTone.accent,
        onTap: () => open(AppRoutes.hadithBooks),
      ),
      Shortcut(
        icon: AppIcons.book,
        label: HomeStrings.shortcutQuran,
        tone: IconBoxTone.accent,
        onTap: () => open(AppRoutes.quran),
      ),
      Shortcut(
        icon: AppIcons.compass,
        label: HomeStrings.shortcutQibla,
        tone: IconBoxTone.brand,
        onTap: () => open(AppRoutes.qibla),
      ),
      Shortcut(
        icon: AppIcons.tasbih,
        label: HomeStrings.shortcutAthkar,
        tone: IconBoxTone.brand,
        onTap: () => onOpenTab(MainTab.athkar),
      ),
    ];

    return AppPage(
      spacing: AppSpace.lg,
      header: HomeHeader(
        userName: authRepository.currentUser.firstName,
        today: DateTime.now(),
      ),
      children: [
        NextPrayerCard(onTap: () => onOpenTab(MainTab.prayer)),
        const StoryContinueCard(),
        ShortcutsRow(shortcuts: shortcuts),
        AsyncView<Hadith>(
          load: () => hadithRepository.fetchHadithOfTheDay(DateTime.now()),
          builder: (context, hadith) => HadithCard(
            hadith: hadith,
            onTap: () => open(AppRoutes.hadithBooks),
          ),
        ),
      ],
    );
  }
}
