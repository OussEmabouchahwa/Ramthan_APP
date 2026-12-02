import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/utils/text_scale.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/circle_icon_button.dart';
import '../../core/widgets/switcher_card.dart';
import '../../core/widgets/top_bars.dart';
import 'data/hadith_models.dart';
import 'widgets/hadith_text_card.dart';

/// One hadith book, chapter by chapter (‹ الكتاب 3 ›).
class HadithBookScreen extends StatefulWidget {
  const HadithBookScreen({super.key, required this.book});

  final HadithBook book;

  @override
  State<HadithBookScreen> createState() => _HadithBookScreenState();
}

class _HadithBookScreenState extends State<HadithBookScreen> {
  int _chapter = 1;
  double _textScale = 1;

  void _goTo(int chapter) => setState(() => _chapter = chapter);

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      body: AppPage(
        spacing: AppSpace.md,
        header: CompactTopBar(
          title: book.name,
          action: CircleIconButton(
            icon: AppIcons.textSize,
            style: CircleIconButtonStyle.ghost,
            onPressed: () =>
                setState(() => _textScale = nextTextScale(_textScale)),
          ),
        ),
        children: [
          if (book.chapters > 1)
            SwitcherCard(
              title: HadithStrings.chapter(_chapter),
              subtitle: HadithStrings.ofChapters(book.chapters),
              onPrevious: _chapter > 1 ? () => _goTo(_chapter - 1) : null,
              onNext: _chapter < book.chapters
                  ? () => _goTo(_chapter + 1)
                  : null,
            ),
          AsyncView<List<Hadith>>(
            // New key = new chapter → AsyncView loads again.
            key: ValueKey(_chapter),
            load: () => hadithRepository.fetchChapter(book, _chapter),
            builder: (context, hadiths) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpace.md,
              children: [
                for (final hadith in hadiths)
                  HadithTextCard(hadith: hadith, textScale: _textScale),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
