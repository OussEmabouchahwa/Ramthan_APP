import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/top_bars.dart';
import 'data/story_models.dart';
import 'widgets/reading_bar.dart';
import 'widgets/verse_box.dart';

/// 08 · القراءة — one story, chapter by chapter.
class StoryReaderScreen extends StatefulWidget {
  const StoryReaderScreen({super.key, required this.story});

  final Story story;

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
  static const _minScale = 0.8;
  static const _maxScale = 1.6;
  double _textScale = 1;
  late int _chapter;

  Story get _story => widget.story;
  bool get _isLast => _chapter == _story.chapters.length - 1;

  @override
  void initState() {
    super.initState();
    // Start at the first chapter not read yet.
    final read = progressRepository.progress.value.storyChapters[_story.id];
    _chapter = (read ?? 0).clamp(0, _story.chapters.length - 1);
    progressRepository.openStory(_story.id);
  }

  void _changeTextSize(double step) {
    setState(() {
      _textScale = (_textScale + step).clamp(_minScale, _maxScale);
    });
  }

  /// This chapter is read → save, then next chapter (or close at the end).
  void _finishChapter() {
    final total = _story.chapters.length;
    progressRepository.saveStoryChapters(_story.id, _chapter + 1, total);
    if (_isLast) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _chapter++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final chapter = _story.chapters[_chapter];
    final total = _story.chapters.length;
    final paragraphStyle = AppTextStyles.sacredBody.copyWith(
      fontSize: AppTextStyles.sacredBody.fontSize! * _textScale,
    );
    final verse = chapter.verse;

    return Scaffold(
      body: AppPage(
        spacing: AppSpace.lg,
        header: CompactTopBar(title: _story.title),
        bottom: ReadingBar(
          progress: _chapter / total,
          onBiggerText: () => _changeTextSize(0.1),
          onSmallerText: () => _changeTextSize(-0.1),
        ),
        children: [
          const SizedBox(height: AppSpace.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpace.xxs,
            children: [
              Text(
                StoriesStrings.chapterOf(_chapter + 1, total),
                style: AppTextStyles.label.copyWith(color: c.textAccent),
              ),
              Text(chapter.title, style: AppTextStyles.h1),
            ],
          ),
          Text(chapter.paragraphs.first, style: paragraphStyle),
          if (verse != null)
            VerseBox(
              verse: verse,
              reference: chapter.verseReference ?? '',
              textScale: _textScale,
            ),
          for (final paragraph in chapter.paragraphs.skip(1))
            Text(paragraph, style: paragraphStyle),
          const SizedBox(height: AppSpace.sm),
          AppButton(
            label: _isLast
                ? StoriesStrings.finishStory
                : StoriesStrings.nextChapter,
            icon: _isLast ? AppIcons.check : AppIcons.chevronLeft,
            onPressed: _finishChapter,
          ),
        ],
      ),
    );
  }
}
