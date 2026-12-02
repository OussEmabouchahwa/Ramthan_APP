import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../app/services.dart';
import '../../../core/widgets/continue_card.dart';
import '../data/story_models.dart';

/// "تابع من حيث توقفت" for the last story opened (home + stories page).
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
            if (story == null) return const SizedBox.shrink();
            final read = progress.storyChapters[id] ?? 0;

            return ContinueCard(
              title: story.title,
              progress: read / story.chapters.length,
              onTap: () =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.storyReader, arguments: story),
            );
          },
        );
      },
    );
  }
}
