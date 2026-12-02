/// A hadith with its source.
class Hadith {
  const Hadith({
    required this.number,
    required this.text,
    required this.source,
  });

  final int number;
  final String text;

  /// "صحيح البخاري · 1"
  final String source;
}

/// A hadith book (Bukhari, Muslim…).
class HadithBook {
  const HadithBook({
    required this.edition,
    required this.name,
    required this.chapters,
    required this.hadithCount,
  });

  /// Name of the edition in the API ("ara-bukhari").
  final String edition;
  final String name;

  /// Number of chapters (كتب / أبواب). 1 = small book, no chapters.
  final int chapters;
  final int hadithCount;
}
