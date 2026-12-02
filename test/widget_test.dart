import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sakina/core/theme/app_icons.dart';
import 'package:sakina/core/utils/formatters.dart';
import 'package:sakina/features/prayer/data/adhan_notifications.dart';
import 'package:sakina/features/prayer/data/prayer.dart';
import 'package:sakina/features/prayer/data/prayer_repository.dart';
import 'package:sakina/features/profile/data/progress.dart';
import 'package:sakina/features/qibla/data/qibla_repository.dart';
import 'package:sakina/features/stories/data/story_models.dart';

void main() {
  group('formatters', () {
    test('formatCountdown', () {
      expect(
        formatCountdown(const Duration(minutes: 33, seconds: 52)),
        '00:33:52',
      );
      expect(formatCountdown(const Duration(seconds: -5)), '00:00:00');
    });

    test('formatNumber', () {
      expect(formatNumber(3196), '3,196');
      expect(formatNumber(12), '12');
      expect(formatNumber(1234567), '1,234,567');
    });

    test('formatClock and formatDateKey', () {
      expect(formatClock(DateTime(2026, 12, 1, 5, 2)), '05:02');
      expect(formatDateKey(DateTime(2026, 3, 7)), '2026-03-07');
    });

    test('toArabicDigits', () {
      expect(toArabicDigits(286), '٢٨٦');
    });
  });

  group('findNextPrayer', () {
    Prayer at(String name, int h, int m, {bool isPrayer = true}) => Prayer(
      name: name,
      time: DateTime(2026, 12, 1, h, m),
      icon: AppIcons.sun,
      isPrayer: isPrayer,
    );
    final day = [
      at('الفجر', 5, 52),
      at('الشروق', 7, 22, isPrayer: false),
      at('الظهر', 12, 15),
      at('العصر', 14, 49),
      at('المغرب', 17, 8),
      at('العشاء', 18, 35),
    ];

    test('next prayer after 11:41 is Dhuhr', () {
      expect(findNextPrayer(day, DateTime(2026, 12, 1, 11, 41))?.name, 'الظهر');
    });

    test('sunrise is never the next prayer', () {
      expect(findNextPrayer(day, DateTime(2026, 12, 1, 6))?.name, 'الظهر');
    });

    test('after Isha there is none today', () {
      expect(findNextPrayer(day, DateTime(2026, 12, 1, 22)), isNull);
    });
  });

  test('distance from Sfax to the Kaaba is about 3,200 km', () {
    final km = distanceToKaabaKm(34.7406, 10.7603);
    expect(km, closeTo(3196, 40));
  });

  group('UserProgress', () {
    final today = DateTime(2026, 12, 10);
    final progress = UserProgress(
      athkarPerDay: {
        '2026-12-10': 5,
        '2026-12-09': 3,
        '2026-12-08': 2,
        '2026-12-01': 9, // outside the week, breaks the streak
      },
      athkarDone: {'أذكار الصباح': '2026-12-10'},
    );

    test('streak and week count', () {
      expect(progress.streakDays(today), 3);
      expect(progress.athkarThisWeek(today), 10);
    });

    test('done today', () {
      expect(progress.isAthkarDoneToday('أذكار الصباح', today), isTrue);
      expect(progress.isAthkarDoneToday('أذكار المساء', today), isFalse);
    });

    test('JSON round trip', () {
      final copy = UserProgress.fromJson(progress.toJson());
      expect(copy.athkarPerDay, progress.athkarPerDay);
      expect(copy.athkarDone, progress.athkarDone);
    });
  });

  test('adhan: muted prayer, sunrise and main switch', () {
    Prayer p(String name, {bool isPrayer = true}) => Prayer(
      name: name,
      time: DateTime(2026),
      icon: AppIcons.sun,
      isPrayer: isPrayer,
    );
    const settings = AdhanSettings(mutedPrayers: {'العصر'});
    expect(settings.isOn(p('الظهر')), isTrue);
    expect(settings.isOn(p('العصر')), isFalse);
    expect(settings.isOn(p('الشروق', isPrayer: false)), isFalse);
    expect(const AdhanSettings(enabled: false).isOn(p('الظهر')), isFalse);
  });

  test('stories.json is valid and every chapter has a verse', () {
    final json = jsonDecode(
      File('assets/data/stories.json').readAsStringSync(),
    );
    final stories = [
      for (final s in json['stories'] as List)
        Story.fromJson(s as Map<String, dynamic>),
    ];
    expect(stories, isNotEmpty);
    for (final story in stories) {
      expect(story.chapters, isNotEmpty);
      for (final chapter in story.chapters) {
        expect(chapter.paragraphs, isNotEmpty);
        expect(chapter.verse, startsWith('﴿'));
      }
    }
  });

  test('story progress survives JSON', () {
    const p = UserProgress(
      storyChapters: {'adam': 2},
      finishedStories: {'nuh'},
      lastStory: 'adam',
    );
    final copy = UserProgress.fromJson(jsonDecode(jsonEncode(p.toJson())));
    expect(copy.storyChapters, {'adam': 2});
    expect(copy.finishedStories, {'nuh'});
    expect(copy.lastStory, 'adam');
  });
}
