import '../../../core/utils/formatters.dart';

/// What the user did in the app. Saved on the phone and in Firestore.
class UserProgress {
  const UserProgress({
    this.athkarDone = const {},
    this.athkarPerDay = const {},
    this.lastSurah,
    this.storyChapters = const {},
    this.finishedStories = const {},
    this.lastStory,
    this.lastSync,
  });

  /// Category id → day it was finished ("2026-12-01").
  final Map<String, String> athkarDone;

  /// Day ("2026-12-01") → number of athkar said that day.
  final Map<String, int> athkarPerDay;

  /// Last surah opened (to continue reading).
  final int? lastSurah;

  /// Story id → number of chapters already read.
  final Map<String, int> storyChapters;

  /// Ids of the stories read until the end.
  final Set<String> finishedStories;

  /// Last story opened (for "تابع من حيث توقفت").
  final String? lastStory;

  /// Last time it was saved in the cloud (null = never).
  final DateTime? lastSync;

  bool isAthkarDoneToday(String categoryId, DateTime today) =>
      athkarDone[categoryId] == formatDateKey(today);

  /// Athkar said in the last 7 days.
  int athkarThisWeek(DateTime today) {
    var total = 0;
    for (var i = 0; i < 7; i++) {
      final day = today.subtract(Duration(days: i));
      total += athkarPerDay[formatDateKey(day)] ?? 0;
    }
    return total;
  }

  /// Days in a row with at least one dhikr (today or yesterday counts).
  int streakDays(DateTime today) {
    var day = today;
    if (!athkarPerDay.containsKey(formatDateKey(day))) {
      day = day.subtract(const Duration(days: 1));
    }
    var streak = 0;
    while (athkarPerDay.containsKey(formatDateKey(day))) {
      streak++;
      day = day.subtract(const Duration(days: 1));
    }
    return streak;
  }

  UserProgress copyWith({
    Map<String, String>? athkarDone,
    Map<String, int>? athkarPerDay,
    int? lastSurah,
    Map<String, int>? storyChapters,
    Set<String>? finishedStories,
    String? lastStory,
    DateTime? lastSync,
  }) => UserProgress(
    athkarDone: athkarDone ?? this.athkarDone,
    athkarPerDay: athkarPerDay ?? this.athkarPerDay,
    lastSurah: lastSurah ?? this.lastSurah,
    storyChapters: storyChapters ?? this.storyChapters,
    finishedStories: finishedStories ?? this.finishedStories,
    lastStory: lastStory ?? this.lastStory,
    lastSync: lastSync ?? this.lastSync,
  );

  // ---- To / from JSON (phone storage and Firestore) ----

  Map<String, dynamic> toJson() => {
    'athkarDone': athkarDone,
    'athkarPerDay': athkarPerDay,
    'lastSurah': lastSurah,
    'storyChapters': storyChapters,
    'finishedStories': finishedStories.toList(),
    'lastStory': lastStory,
    'lastSync': lastSync?.toIso8601String(),
  };

  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
    athkarDone: Map<String, String>.from(json['athkarDone'] as Map? ?? {}),
    athkarPerDay: _intMap(json['athkarPerDay']),
    lastSurah: json['lastSurah'] as int?,
    storyChapters: _intMap(json['storyChapters']),
    finishedStories: {
      for (final id in json['finishedStories'] as List? ?? []) '$id',
    },
    lastStory: json['lastStory'] as String?,
    lastSync: DateTime.tryParse('${json['lastSync']}'),
  );

  /// {"a": 1} from JSON (numbers can come as int or double).
  static Map<String, int> _intMap(Object? json) => {
    for (final MapEntry(:key, :value) in (json as Map? ?? {}).entries)
      '$key': (value as num).toInt(),
  };
}
