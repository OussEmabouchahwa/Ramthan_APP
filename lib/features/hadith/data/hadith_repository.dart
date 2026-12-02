import '../../../core/constants/app_config.dart';
import '../../../core/network/api_client.dart';
import 'hadith_models.dart';

/// Hadith books (fawazahmed0 hadith-api, Arabic text).
class HadithRepository {
  HadithRepository(this._api);

  final ApiClient _api;

  /// The books we show, with their size (from the API metadata).
  static const books = [
    HadithBook(
      edition: 'ara-bukhari',
      name: 'صحيح البخاري',
      chapters: 97,
      hadithCount: 7589,
    ),
    HadithBook(
      edition: 'ara-muslim',
      name: 'صحيح مسلم',
      chapters: 56,
      hadithCount: 7563,
    ),
    HadithBook(
      edition: 'ara-abudawud',
      name: 'سنن أبي داود',
      chapters: 43,
      hadithCount: 5274,
    ),
    HadithBook(
      edition: 'ara-tirmidhi',
      name: 'جامع الترمذي',
      chapters: 49,
      hadithCount: 3998,
    ),
    HadithBook(
      edition: 'ara-nasai',
      name: 'سنن النسائي',
      chapters: 51,
      hadithCount: 5765,
    ),
    HadithBook(
      edition: 'ara-ibnmajah',
      name: 'سنن ابن ماجه',
      chapters: 37,
      hadithCount: 4343,
    ),
    HadithBook(
      edition: 'ara-malik',
      name: 'موطأ مالك',
      chapters: 61,
      hadithCount: 1858,
    ),
    HadithBook(
      edition: 'ara-nawawi',
      name: 'الأربعون النووية',
      chapters: 1,
      hadithCount: 42,
    ),
    HadithBook(
      edition: 'ara-qudsi',
      name: 'الأحاديث القدسية',
      chapters: 1,
      hadithCount: 40,
    ),
    HadithBook(
      edition: 'ara-dehlawi',
      name: 'أربعون الدهلوي',
      chapters: 1,
      hadithCount: 40,
    ),
  ];

  /// The hadiths of one chapter of [book] (chapters start at 1).
  Future<List<Hadith>> fetchChapter(HadithBook book, int chapter) async {
    final json = await _api.getJson(
      '${ApiUrls.hadith}/${book.edition}/sections/$chapter.min.json',
      cacheOnly: true, // books never change
    );
    return _toHadiths(json['hadiths'] as List, book);
  }

  /// A different hadith from الأربعون النووية every day.
  Future<Hadith> fetchHadithOfTheDay(DateTime day) async {
    final book = books.firstWhere((b) => b.edition == 'ara-nawawi');
    final hadiths = await fetchChapter(book, 1);
    final dayOfYear = day.difference(DateTime(day.year)).inDays;
    return hadiths[dayOfYear % hadiths.length];
  }

  static List<Hadith> _toHadiths(List list, HadithBook book) => [
    for (final h in list)
      if ((h['text'] as String).trim().isNotEmpty)
        Hadith(
          number: (h['hadithnumber'] as num).toInt(),
          text: (h['text'] as String).trim(),
          source: '${book.name} · ${(h['hadithnumber'] as num).toInt()}',
        ),
  ];
}
