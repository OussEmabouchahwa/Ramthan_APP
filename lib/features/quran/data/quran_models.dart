/// One surah in the list (without its verses).
class Surah {
  const Surah({
    required this.number,
    required this.name,
    required this.ayahCount,
    required this.isMeccan,
  });

  final int number;

  /// "سُورَةُ البَقَرَةِ"
  final String name;
  final int ayahCount;
  final bool isMeccan;

  /// No بسملة before الفاتحة (it is its first verse) and before التوبة.
  bool get hasBasmala => number != 1 && number != 9;
}

/// One verse.
class Ayah {
  const Ayah({required this.number, required this.text});

  /// Number inside the surah (1, 2, 3…).
  final int number;
  final String text;
}
