/// A prophet's story, made of chapters.
class Story {
  const Story({
    required this.id,
    required this.number,
    required this.title,
    required this.minutes,
    required this.chapters,
  });

  /// "adam", "nuh"… (also the Firestore document id).
  final String id;
  final int number;
  final String title;

  /// Reading time.
  final int minutes;
  final List<StoryChapter> chapters;

  factory Story.fromJson(Map<String, dynamic> json) => Story(
    id: json['id'] as String,
    number: (json['number'] as num).toInt(),
    title: json['title'] as String,
    minutes: (json['minutes'] as num).toInt(),
    chapters: [
      for (final c in json['chapters'] as List)
        StoryChapter.fromJson(Map<String, dynamic>.from(c as Map)),
    ],
  );
}

/// One chapter: paragraphs + a Quran verse shown after the first paragraph.
class StoryChapter {
  const StoryChapter({
    required this.title,
    required this.paragraphs,
    this.verse,
    this.verseReference,
  });

  final String title;
  final List<String> paragraphs;
  final String? verse;
  final String? verseReference;

  factory StoryChapter.fromJson(Map<String, dynamic> json) => StoryChapter(
    title: json['title'] as String,
    paragraphs: [for (final p in json['paragraphs'] as List) '$p'],
    verse: json['verse'] as String?,
    verseReference: json['verseReference'] as String?,
  );
}
