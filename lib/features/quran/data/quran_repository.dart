import '../../../core/constants/app_config.dart';
import '../../../core/network/api_client.dart';
import 'quran_models.dart';

/// The Quran (alquran.cloud API, Uthmani text).
/// The Quran never changes → everything is read from the saved copy
/// after the first download.
class QuranRepository {
  QuranRepository(this._api);

  final ApiClient _api;

  static const basmala = 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ';

  /// The 114 surahs.
  Future<List<Surah>> fetchSurahs() async {
    final json = await _api.getJson('${ApiUrls.quran}/surah', cacheOnly: true);
    final list = json['data'] as List;
    return list.map((s) => _toSurah(s as Map<String, dynamic>)).toList();
  }

  /// The verses of surah number [number].
  Future<List<Ayah>> fetchAyahs(int number) async {
    final json = await _api.getJson(
      '${ApiUrls.quran}/surah/$number/quran-uthmani',
      cacheOnly: true,
    );
    final list = json['data']['ayahs'] as List;

    return [
      for (final a in list)
        Ayah(
          number: a['numberInSurah'] as int,
          text: _cleanText(a['text'] as String, number, a['numberInSurah']),
        ),
    ];
  }

  static Surah _toSurah(Map<String, dynamic> s) => Surah(
    number: s['number'] as int,
    name: s['name'] as String,
    ayahCount: s['numberOfAyahs'] as int,
    isMeccan: s['revelationType'] == 'Meccan',
  );

  /// The API puts the بسملة (4 words) at the start of the first verse of
  /// each surah. We show it as a title instead, so we remove it here.
  static String _cleanText(String text, int surah, Object? ayahNumber) {
    final clean = text.replaceAll('\uFEFF', '').trim();
    final words = clean.split(' ');
    final startsWithBasmala =
        words.length > 4 && words.first.replaceAll(_harakat, '') == 'بسم';
    if (surah != 1 && ayahNumber == 1 && startsWithBasmala) {
      return words.skip(4).join(' ');
    }
    return clean;
  }

  /// Arabic vowel marks (fatha, kasra, shadda…), to compare letters only.
  static final _harakat = RegExp(
    '[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]',
  );
}
