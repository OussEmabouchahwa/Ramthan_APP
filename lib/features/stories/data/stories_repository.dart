import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../core/firebase/firebase_setup.dart';
import 'story_models.dart';

/// Stories of the prophets.
///
///  1. From Firestore (collection "stories"), so new stories can be added
///     without updating the app (see tool/seed_firestore).
///  2. If Firebase is off, offline or empty → the copy inside the app
///     (assets/data/stories.json, the same file used to fill Firestore).
class StoriesRepository {
  static const _asset = 'assets/data/stories.json';

  List<Story>? _stories;

  Future<List<Story>> fetchStories() async {
    return _stories ??= await _fromFirestore() ?? await _fromAsset();
  }

  /// One story by its id (null if it does not exist).
  Future<Story?> fetchStory(String id) async {
    final all = await fetchStories();
    for (final story in all) {
      if (story.id == id) return story;
    }
    return null;
  }

  Future<List<Story>?> _fromFirestore() async {
    if (!FirebaseSetup.isReady) return null;
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .orderBy('number')
          .get();
      if (snapshot.docs.isEmpty) return null;
      return [
        for (final doc in snapshot.docs)
          Story.fromJson({...doc.data(), 'id': doc.id}),
      ];
    } catch (error) {
      debugPrint('Stories from Firestore failed: $error');
      return null;
    }
  }

  Future<List<Story>> _fromAsset() async {
    final json = jsonDecode(await rootBundle.loadString(_asset));
    return [
      for (final s in json['stories'] as List)
        Story.fromJson(s as Map<String, dynamic>),
    ];
  }
}

/// Arabic words for "chapters" and "minutes" (3–10 → دقائق, 11+ → دقيقة).
String chaptersLabel(int n) => n <= 10 ? '$n فصول' : '$n فصلًا';
String minutesLabel(int n) => n <= 10 ? '$n دقائق' : '$n دقيقة';

/// "4 فصول · 12 دقيقة"
String storyDetails(Story s) =>
    '${chaptersLabel(s.chapters.length)} · ${minutesLabel(s.minutes)}';
