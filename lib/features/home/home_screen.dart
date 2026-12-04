import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_icon.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/glass_panel.dart';
import '../hadith/data/hadith_models.dart';
import '../prayer/data/prayer.dart';
import '../shell/main_shell.dart';
import '../stories/widgets/story_continue_card.dart';
import 'widgets/hadith_card.dart';
import 'widgets/next_prayer_card.dart';

/// 02 · الرئيسية
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenTab});

  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    void open(String route) => Navigator.of(context).pushNamed(route);

    return AppPage(
      art: false, // the hero has its own mosque and moon
      titleWidget: const _Wordmark(),
      actions: [
        IconButton(
          icon: const Icon(AppIcons.bell),
          tooltip: AppStrings.tabPrayer,
          onPressed: () => onOpenTab(MainTab.prayer),
        ),
      ],
      children: [
        _GlassHero(
          child: NextPrayerSection(onTap: () => onOpenTab(MainTab.prayer)),
        ),
        const SizedBox(height: 22),
        const StoryContinueCard(),
        const SizedBox(height: 18),
        Inset(
          child: Wrap(
            spacing: AppSpace.sm,
            runSpacing: AppSpace.sm,
            children: [
              _Shortcut(
                icon: const SvgIcon(AppIcons.tasbih),
                label: HomeStrings.shortcutAthkar,
                onTap: () => onOpenTab(MainTab.athkar),
              ),
              _Shortcut(
                icon: const Icon(AppIcons.compass),
                label: HomeStrings.shortcutQibla,
                onTap: () => open(AppRoutes.qibla),
              ),
              _Shortcut(
                icon: const Icon(AppIcons.quran),
                label: HomeStrings.shortcutQuran,
                onTap: () => open(AppRoutes.quran),
              ),
              _Shortcut(
                icon: const Icon(AppIcons.hadith),
                label: HomeStrings.shortcutHadith,
                onTap: () => open(AppRoutes.hadithBooks),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.xs),
        AsyncView<Hadith>(
          load: () => hadithRepository.fetchHadithOfTheDay(DateTime.now()),
          builder: (context, hadith) => HadithOfTheDay(
            hadith: hadith,
            onMore: () => open(AppRoutes.hadithBooks),
          ),
        ),
      ],
    );
  }
}

/// « سكينة » in gold kufi + today's date (Gregorian · Hijri).
class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final today = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.appName,
          style: AppTextStyles.wordmark.copyWith(color: c.goldText),
        ),
        FutureBuilder<PrayerDay>(
          future: prayerRepository.fetchDay(today),
          builder: (context, snapshot) {
            final hijri = snapshot.data?.hijriDate;
            return Text(
              hijri == null
                  ? formatDayMonth(today)
                  : '${formatDayMonth(today)} · $hijri',
              style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
            );
          },
        ),
      ],
    );
  }
}

/// The next prayer on a glass panel, with the mosque rising behind its
/// top corner and a gold moon under it (the glass blurs both).
class _GlassHero extends StatelessWidget {
  const _GlassHero({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Stack(
      children: [
        PositionedDirectional(
          top: 0,
          end: AppSpace.md,
          child: ExcludeSemantics(
            child: SvgIcon(
              AppIcons.mosqueArt,
              size: 150,
              color: c.gold.withValues(alpha: 0.5),
            ),
          ),
        ),
        PositionedDirectional(
          bottom: 24,
          start: 8,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.gold.withValues(alpha: 0.28),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 64),
          child: GlassPanel(
            padding: const EdgeInsets.fromLTRB(8, 20, 8, 20),
            child: child,
          ),
        ),
      ],
    );
  }
}

/// One of the 4 shortcuts: an M3 action chip.
class _Shortcut extends StatelessWidget {
  const _Shortcut({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(avatar: icon, label: Text(label), onPressed: onTap);
  }
}
