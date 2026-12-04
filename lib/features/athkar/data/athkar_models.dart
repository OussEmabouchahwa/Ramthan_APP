import 'package:flutter/widgets.dart';

/// Filters at the top of the athkar page.
enum AthkarFilter {
  all('الكل'),
  prayer('الصلاة'),
  daily('اليومية'),
  duas('الأدعية');

  const AthkarFilter(this.label);
  final String label;
}

/// One category of athkar (morning, evening, after prayer…).
class AthkarCategory {
  const AthkarCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.filter,
    required this.athkar,
  });

  /// Name in the API (also used to save "done today").
  final String id;
  final String title;
  final String subtitle;
  final Widget icon;
  final AthkarFilter filter;
  final List<Dhikr> athkar;
}

/// One dhikr to repeat [repeat] times.
class Dhikr {
  const Dhikr({required this.text, required this.source, this.repeat = 1});

  final String text;
  final String source;
  final int repeat;
}
