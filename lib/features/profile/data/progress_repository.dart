import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/utils/formatters.dart';
import '../../auth/data/auth_repository.dart';
import 'progress.dart';

/// Saves the user progress:
///  - always on the phone (SharedPreferences)
///  - and in Firestore (users/{uid}) when someone is signed in.
///
/// Pages listen to [progress] to update themselves:
///   ValueListenableBuilder(valueListenable: progressRepository.progress, …)
class ProgressRepository {
  ProgressRepository(this._auth);

  final AuthRepository _auth;
  final progress = ValueNotifier(const UserProgress());

  static const _storageKey = 'user_progress';

  /// Reads the copy saved on the phone (call once at start).
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storageKey);
    if (saved != null) {
      progress.value = UserProgress.fromJson(jsonDecode(saved));
    }
  }

  /// After sign in: take the progress saved in the cloud, if any.
  Future<void> downloadFromCloud() async {
    final DocumentSnapshot<Map<String, dynamic>>? doc;
    try {
      doc = await _userDoc()?.get();
    } catch (error) {
      debugPrint('Progress download failed: $error');
      return; // offline: keep the phone copy
    }
    final cloud = doc?.data()?['progress'];
    if (cloud is Map<String, dynamic>) {
      await _save(UserProgress.fromJson(cloud), upload: false);
    } else {
      await _save(progress.value); // first time: send the phone copy
    }
  }

  /// A category of athkar was finished ([count] athkar said).
  Future<void> markAthkarDone(String categoryId, int count) {
    final p = progress.value;
    final today = formatDateKey(DateTime.now());
    return _save(
      p.copyWith(
        athkarDone: {...p.athkarDone, categoryId: today},
        athkarPerDay: {
          ...p.athkarPerDay,
          today: (p.athkarPerDay[today] ?? 0) + count,
        },
      ),
    );
  }

  Future<void> saveLastSurah(int number) =>
      _save(progress.value.copyWith(lastSurah: number));

  /// A story was opened (shown in "تابع من حيث توقفت").
  Future<void> openStory(String storyId) =>
      _save(progress.value.copyWith(lastStory: storyId));

  /// [chaptersRead] chapters of the story are read ([total] in the story).
  Future<void> saveStoryChapters(String storyId, int chaptersRead, int total) {
    final p = progress.value;
    final best = chaptersRead > (p.storyChapters[storyId] ?? 0)
        ? chaptersRead
        : p.storyChapters[storyId]!;
    return _save(
      p.copyWith(
        lastStory: storyId,
        storyChapters: {...p.storyChapters, storyId: best},
        finishedStories: best >= total
            ? {...p.finishedStories, storyId}
            : p.finishedStories,
      ),
    );
  }

  /// Forget everything on this phone (after sign out).
  Future<void> clear() async {
    progress.value = const UserProgress();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }

  // ----------------------------------------------------------------

  Future<void> _save(UserProgress value, {bool upload = true}) async {
    progress.value = value;
    await _saveOnPhone();
    // Not awaited: when offline, Firestore waits for the network.
    if (upload) unawaited(_upload());
  }

  Future<void> _saveOnPhone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(progress.value.toJson()));
  }

  /// Sends the progress to Firestore (it keeps it and retries when offline).
  Future<void> _upload() async {
    final doc = _userDoc();
    if (doc == null) return;
    try {
      final synced = progress.value.copyWith(lastSync: DateTime.now());
      await doc.set({'progress': synced.toJson()}, SetOptions(merge: true));
      progress.value = progress.value.copyWith(lastSync: synced.lastSync);
      await _saveOnPhone();
    } catch (error) {
      debugPrint('Progress upload failed: $error');
    }
  }

  DocumentReference<Map<String, dynamic>>? _userDoc() {
    final uid = _auth.userId;
    if (uid == null) return null;
    return FirebaseFirestore.instance.collection('users').doc(uid);
  }
}
