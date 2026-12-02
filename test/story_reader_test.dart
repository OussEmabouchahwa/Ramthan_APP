import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sakina/app/services.dart';
import 'package:sakina/core/constants/app_strings.dart';
import 'package:sakina/core/theme/app_theme.dart';
import 'package:sakina/features/stories/data/story_models.dart';
import 'package:sakina/features/stories/story_reader_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('reader goes chapter by chapter and saves the progress', (
    tester,
  ) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final json = jsonDecode(
      File('assets/data/stories.json').readAsStringSync(),
    );
    final story = Story.fromJson(json['stories'][1]); // Idris: 2 chapters

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: StoryReaderScreen(story: story),
        ),
      ),
    );

    expect(find.text(story.chapters[0].title), findsOneWidget);
    await tester.ensureVisible(find.text(StoriesStrings.nextChapter));
    await tester.tap(find.text(StoriesStrings.nextChapter));
    await tester.pump();
    expect(find.text(story.chapters[1].title), findsOneWidget);

    await tester.ensureVisible(find.text(StoriesStrings.finishStory));
    await tester.tap(find.text(StoriesStrings.finishStory));
    await tester.pump();
    final progress = progressRepository.progress.value;
    expect(progress.finishedStories, contains(story.id));
    expect(progress.storyChapters[story.id], 2);
  });
}
