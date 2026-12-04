import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/text_scale.dart';
import '../../core/widgets/app_page.dart';
import 'data/story_models.dart';
import 'widgets/reading_bar.dart';

/// 08 · القراءة — one story, chapter by chapter.
class StoryReaderScreen extends StatefulWidget {
  const StoryReaderScreen({super.key, required this.story});

  final Story story;

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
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
    TextStyle scaled(TextStyle s) =>
        s.copyWith(fontSize: s.fontSize! * _textScale);
    final paragraphStyle = scaled(
      AppTextStyles.sacred.copyWith(height: 1.85, color: c.ink),
    );
    final verse = chapter.verse;

    return AppPage(
      art: false,
      title: _story.title,
      actions: [
        IconButton(
          icon: const Icon(AppIcons.textSize),
          tooltip: AppStrings.textSize,
          onPressed: () =>
              setState(() => _textScale = nextTextScale(_textScale)),
        ),
      ],
      bottom: ReadingBar(
        progress: _chapter / total,
        nextLabel: _isLast
            ? StoriesStrings.finishStory
            : StoriesStrings.nextChapter,
        onNext: _finishChapter,
      ),
      children: [
        Inset(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpace.lg,
            children: [
              const SizedBox(height: AppSpace.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chapter.title,
                    style: AppTextStyles.headlineLarge.copyWith(
                      fontSize: 34,
                      color: c.ink,
                    ),
                  ),
                  Text(
                    StoriesStrings.chapterOf(_chapter + 1, total),
                    style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                  ),
                ],
              ),
              Text(chapter.paragraphs.first, style: paragraphStyle),
              if (verse != null)
                Column(
                  spacing: AppSpace.sm,
                  children: [
                    Text(
                      verse,
                      textAlign: TextAlign.center,
                      style: scaled(
                        AppTextStyles.verse.copyWith(color: c.gold2),
                      ),
                    ),
                    Text(
                      chapter.verseReference ?? '',
                      style: AppTextStyles.bodySmall.copyWith(color: c.ink2),
                    ),
                  ],
                ),
              for (final paragraph in chapter.paragraphs.skip(1))
                Text(paragraph, style: paragraphStyle),
            ],
          ),
        ),
      ],
    );
  }
}
