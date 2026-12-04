import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/utils/text_scale.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import 'data/quran_models.dart';
import 'widgets/surah_text.dart';

/// One surah: the بسملة + all its verses.
class SurahScreen extends StatefulWidget {
  const SurahScreen({super.key, required this.surah});

  final Surah surah;

  @override
  State<SurahScreen> createState() => _SurahScreenState();
}

class _SurahScreenState extends State<SurahScreen> {
  double _textScale = 1;

  @override
  void initState() {
    super.initState();
    progressRepository.saveLastSurah(widget.surah.number);
  }

  @override
  Widget build(BuildContext context) {
    final surah = widget.surah;
    return AppPage(
      art: false,
      title: surah.name,
      actions: [
        IconButton(
          icon: const Icon(AppIcons.textSize),
          tooltip: AppStrings.textSize,
          onPressed: () =>
              setState(() => _textScale = nextTextScale(_textScale)),
        ),
      ],
      children: [
        AsyncView<List<Ayah>>(
          load: () => quranRepository.fetchAyahs(surah.number),
          builder: (context, ayahs) =>
              SurahText(surah: surah, ayahs: ayahs, textScale: _textScale),
        ),
      ],
    );
  }
}
