import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/dot_progress.dart';
import '../../core/widgets/list_group.dart';
import 'data/quran_models.dart';

/// القرآن الكريم — the 114 surahs.
class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: QuranStrings.title,
      subtitle: QuranStrings.subtitle,
      children: [
        AsyncView<List<Surah>>(
          load: quranRepository.fetchSurahs,
          builder: (context, surahs) => _SurahList(surahs: surahs),
        ),
      ],
    );
  }
}

class _SurahList extends StatelessWidget {
  const _SurahList({required this.surahs});

  final List<Surah> surahs;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    void open(Surah s) =>
        Navigator.of(context).pushNamed(AppRoutes.surah, arguments: s);

    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) {
        final last = progress.lastSurah;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Continue where the user stopped.
            if (last != null) ...[
              ListGroup(
                children: [
                  ListTile(
                    leading: const ListLead(icon: Icon(AppIcons.quran)),
                    title: Text(surahs[last - 1].name),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: AppSpace.sm),
                      child: DotProgress.fraction(value: last / surahs.length),
                    ),
                    trailing: const ListChevron(),
                    onTap: () => open(surahs[last - 1]),
                  ),
                ],
              ),
              const SizedBox(height: AppSpace.xl),
            ],
            ListGroup(
              children: [
                for (final surah in surahs)
                  ListTile(
                    leading: ListLead(
                      icon: Text(
                        '${surah.number}',
                        style: AppTextStyles.tabular(
                          AppTextStyles.label,
                        ).copyWith(color: c.goldText),
                      ),
                    ),
                    title: Text(surah.name),
                    subtitle: Text(
                      '${surah.isMeccan ? QuranStrings.meccan : QuranStrings.medinan}'
                      ' · ${QuranStrings.ayahs(surah.ayahCount)}',
                    ),
                    trailing: const ListChevron(),
                    onTap: () => open(surah),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
