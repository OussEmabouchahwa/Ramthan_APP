import 'package:flutter/material.dart';

import '../features/athkar/athkar_session_screen.dart';
import '../features/athkar/data/athkar_models.dart';
import '../features/auth/login_screen.dart';
import '../features/hadith/data/hadith_models.dart';
import '../features/hadith/hadith_book_screen.dart';
import '../features/hadith/hadith_books_screen.dart';
import '../features/qibla/qibla_screen.dart';
import '../features/quran/data/quran_models.dart';
import '../features/quran/quran_screen.dart';
import '../features/quran/surah_screen.dart';
import '../features/shell/main_shell.dart';
import '../features/stories/data/story_models.dart';
import '../features/stories/story_reader_screen.dart';
import 'services.dart';

/// All page names in one place.
///   Navigator.pushNamed(context, AppRoutes.qibla);
///
/// Some pages need data → pass it with `arguments`:
///   Navigator.pushNamed(context, AppRoutes.surah, arguments: surah);
abstract final class AppRoutes {
  static const login = '/login';
  static const main = '/';
  static const qibla = '/qibla';
  static const athkarSession = '/athkar/session'; // arguments: AthkarCategory
  static const storyReader = '/stories/reader'; // arguments: Story
  static const quran = '/quran';
  static const surah = '/quran/surah'; // arguments: Surah
  static const hadithBooks = '/hadith';
  static const hadithBook = '/hadith/book'; // arguments: HadithBook

  /// The first page: home if already signed in, else login.
  static String get initial => authRepository.isSignedIn ? main : login;

  /// Which widget to show for each name.
  static final Map<String, WidgetBuilder> pages = {
    login: (_) => const LoginScreen(),
    main: (_) => const MainShell(),
    qibla: (_) => const QiblaScreen(),
    athkarSession: (context) =>
        AthkarSessionScreen(category: _argument<AthkarCategory>(context)),
    storyReader: (context) =>
        StoryReaderScreen(story: _argument<Story>(context)),
    quran: (_) => const QuranScreen(),
    surah: (context) => SurahScreen(surah: _argument<Surah>(context)),
    hadithBooks: (_) => const HadithBooksScreen(),
    hadithBook: (context) =>
        HadithBookScreen(book: _argument<HadithBook>(context)),
  };

  /// The `arguments` given to pushNamed.
  static T _argument<T>(BuildContext context) =>
      ModalRoute.of(context)!.settings.arguments as T;
}
