import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/text_scale.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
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
    final c = context.colors;
    final book = widget.book;
    return AppPage(
      title: book.name,
      actions: [
        IconButton(
          icon: const Icon(AppIcons.textSize),
          tooltip: AppStrings.textSize,
          onPressed: () =>
              setState(() => _textScale = nextTextScale(_textScale)),
        ),
      ],
      children: [
        // Chapter switcher.
        if (book.chapters > 1)
          SizedBox(
            height: 56,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(AppIcons.previous),
                  onPressed: _chapter > 1 ? () => _goTo(_chapter - 1) : null,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        HadithStrings.chapter(_chapter),
                        style: AppTextStyles.title.copyWith(color: c.ink),
                      ),
                      Text(
                        HadithStrings.ofChapters(book.chapters),
                        style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(AppIcons.next),
                  onPressed: _chapter < book.chapters
                      ? () => _goTo(_chapter + 1)
                      : null,
                ),
              ],
            ),
          ),
        const SizedBox(height: AppSpace.md),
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
    );
  }
}
