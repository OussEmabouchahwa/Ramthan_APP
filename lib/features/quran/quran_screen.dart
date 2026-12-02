import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/widgets/app_list_tile.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/continue_card.dart';
import '../../core/widgets/number_medallion.dart';
import '../../core/widgets/status_marks.dart';
import '../../core/widgets/top_bars.dart';
import 'data/quran_models.dart';

/// القرآن الكريم — the 114 surahs.
class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppPage(
        header: const CompactTopBar(title: QuranStrings.title),
        children: [
          AsyncView<List<Surah>>(
            load: quranRepository.fetchSurahs,
            builder: (context, surahs) => _SurahList(surahs: surahs),
          ),
        ],
      ),
    );
  }
}

class _SurahList extends StatelessWidget {
  const _SurahList({required this.surahs});

  final List<Surah> surahs;

  @override
  Widget build(BuildContext context) {
    void open(Surah s) =>
        Navigator.of(context).pushNamed(AppRoutes.surah, arguments: s);

    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) {
        final last = progress.lastSurah;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpace.sm,
          children: [
            if (last != null) ...[
              ContinueCard(
                title: surahs[last - 1].name,
                progress: last / surahs.length,
                onTap: () => open(surahs[last - 1]),
              ),
              const SizedBox(height: AppSpace.sm),
            ],
            for (final surah in surahs)
              AppListTile(
                leading: NumberMedallion(number: surah.number),
                title: surah.name,
                subtitle:
                    '${surah.isMeccan ? QuranStrings.meccan : QuranStrings.medinan}'
                    ' · ${QuranStrings.ayahs(surah.ayahCount)}',
                trailing: const ChevronMark(),
                onTap: () => open(surah),
              ),
          ],
        );
      },
    );
  }
}
