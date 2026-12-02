// Text size button used by the athkar, Quran and hadith pages.

/// Cycles the reading text size: normal → big → bigger → normal.
///   setState(() => _textScale = nextTextScale(_textScale));
double nextTextScale(double current) => current >= 1.3 ? 1 : current + 0.15;
