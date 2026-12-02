import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/widgets/app_list_tile.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/number_medallion.dart';
import '../../core/widgets/status_marks.dart';
import '../../core/widgets/top_bars.dart';
import 'data/stories_repository.dart';
import 'data/story_models.dart';
import 'widgets/story_continue_card.dart';

/// 07 · قصص الأنبياء
class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      header: const LargeTopBar(
        title: StoriesStrings.title,
        subtitle: StoriesStrings.subtitle,
      ),
      children: [
        const StoryContinueCard(),
        const SizedBox(height: AppSpace.sm),
        AsyncView<List<Story>>(
          load: storiesRepository.fetchStories,
          builder: (context, stories) => _StoryList(stories: stories),
        ),
      ],
    );
  }
}

/// The stories, with ✓ on the ones read until the end.
class _StoryList extends StatelessWidget {
  const _StoryList({required this.stories});

  final List<Story> stories;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.sm,
        children: [
          for (final story in stories)
            AppListTile(
              leading: NumberMedallion(number: story.number),
              title: story.title,
              subtitle: storyDetails(story),
              trailing: doneOrChevron(
                done: progress.finishedStories.contains(story.id),
              ),
              onTap: () =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.storyReader, arguments: story),
            ),
        ],
      ),
    );
  }
}
