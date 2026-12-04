import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../app/services.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/widgets/dot_progress.dart';
import '../../../core/widgets/list_group.dart';
import '../data/story_models.dart';

/// "Continue reading" for the last story opened (home + stories page):
/// title, "الفصل 2 من 5 · الرؤيا" and a line of gold dots.
/// Shows nothing until the user opens a story.
class StoryContinueCard extends StatelessWidget {
  const StoryContinueCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) {
        final id = progress.lastStory;
        if (id == null) return const SizedBox.shrink();

        return FutureBuilder<Story?>(
          future: storiesRepository.fetchStory(id),
          builder: (context, snapshot) {
            final story = snapshot.data;
            if (story == null || story.chapters.isEmpty) {
              return const SizedBox.shrink();
            }
            final total = story.chapters.length;
            final read = (progress.storyChapters[id] ?? 0).clamp(0, total);
            final current = (read + 1).clamp(1, total);

            return ListGroup(
              children: [
                ListTile(
                  leading: const ListLead(icon: Icon(AppIcons.quran)),
                  title: Text(story.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Text(
                        '${StoriesStrings.chapterOf(current, total)}'
                        ' · ${story.chapters[current - 1].title}',
                      ),
                      DotProgress.fraction(value: read / total),
                    ],
                  ),
                  trailing: const ListChevron(),
                  onTap: () => Navigator.of(
                    context,
                  ).pushNamed(AppRoutes.storyReader, arguments: story),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
