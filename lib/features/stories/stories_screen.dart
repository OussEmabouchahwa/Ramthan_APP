import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/list_group.dart';
import 'data/stories_repository.dart';
import 'data/story_models.dart';
import 'widgets/story_continue_card.dart';

/// 07 · قصص الأنبياء
class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: StoriesStrings.title,
      subtitle: StoriesStrings.subtitle,
      children: [
        const StoryContinueCard(),
        const SizedBox(height: AppSpace.xl),
        AsyncView<List<Story>>(
          load: storiesRepository.fetchStories,
          builder: (context, stories) => _StoryList(stories: stories),
        ),
      ],
    );
  }
}

/// The stories, with « ✓ تمّ » on the ones read until the end.
class _StoryList extends StatelessWidget {
  const _StoryList({required this.stories});

  final List<Story> stories;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) => ListGroup(
        children: [
          for (final story in stories)
            ListTile(
              leading: ListLead(
                icon: Text(
                  '${story.number}',
                  style: AppTextStyles.tabular(
                    AppTextStyles.label,
                  ).copyWith(color: c.goldText),
                ),
              ),
              title: Text(story.title),
              subtitle: Text(storyDetails(story)),
              trailing: progress.finishedStories.contains(story.id)
                  ? const ListDone()
                  : const ListChevron(),
              onTap: () => Navigator.of(
                context,
              ).pushNamed(AppRoutes.storyReader, arguments: story),
            ),
        ],
      ),
    );
  }
}
