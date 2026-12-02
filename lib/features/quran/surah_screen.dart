import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/utils/text_scale.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/circle_icon_button.dart';
import '../../core/widgets/top_bars.dart';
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

    return Scaffold(
      body: AppPage(
        header: CompactTopBar(
          title: surah.name,
          action: CircleIconButton(
            icon: AppIcons.textSize,
            style: CircleIconButtonStyle.ghost,
            onPressed: () =>
                setState(() => _textScale = nextTextScale(_textScale)),
          ),
        ),
        children: [
          const SizedBox(height: AppSpace.sm),
          AsyncView<List<Ayah>>(
            load: () => quranRepository.fetchAyahs(surah.number),
            builder: (context, ayahs) =>
                SurahText(surah: surah, ayahs: ayahs, textScale: _textScale),
          ),
        ],
      ),
    );
  }
}
