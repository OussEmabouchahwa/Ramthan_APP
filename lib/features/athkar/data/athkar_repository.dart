import '../../../core/constants/app_config.dart';
import '../../../core/network/api_client.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_icons.dart';
import '../../../core/widgets/app_icon.dart';
import 'athkar_models.dart';

/// Athkar from Hisn al-Muslim (azkar API).
class AthkarRepository {
  AthkarRepository(this._api);

  final ApiClient _api;

  /// How each API category is shown: API name → (title, subtitle, icon, filter).
  /// The order here is the order on the page.
  static const _looks = {
    'أذكار الصباح': (
      'أذكار الصباح',
      'تُقرأ بعد صلاة الفجر',
      Icon(AppIcons.sun),
      AthkarFilter.daily,
    ),
    'أذكار المساء': (
      'أذكار المساء',
      'تُقرأ بعد صلاة العصر',
      Icon(AppIcons.sunset),
      AthkarFilter.daily,
    ),
    'أذكار بعد السلام من الصلاة المفروضة': (
      'أذكار بعد الصلاة',
      'بعد السلام من الصلاة المفروضة',
      SvgIcon(AppIcons.tasbih),
      AthkarFilter.prayer,
    ),
    'تسابيح': (
      'تسابيح',
      'سبّح الله في كل وقت',
      SvgIcon(AppIcons.tasbih),
      AthkarFilter.daily,
    ),
    'أذكار النوم': (
      'أذكار النوم',
      'قبل أن تنام',
      Icon(AppIcons.moon),
      AthkarFilter.daily,
    ),
    'أذكار الاستيقاظ': (
      'أذكار الاستيقاظ',
      'عند الاستيقاظ من النوم',
      Icon(AppIcons.sun),
      AthkarFilter.daily,
    ),
    'أدعية قرآنية': (
      'أدعية قرآنية',
      'من القرآن الكريم',
      Icon(AppIcons.quran),
      AthkarFilter.duas,
    ),
    'أدعية الأنبياء': (
      'أدعية الأنبياء',
      'كما وردت في القرآن الكريم',
      Icon(AppIcons.hadith),
      AthkarFilter.duas,
    ),
  };

  List<AthkarCategory>? _categories;

  /// All the categories with their athkar.
  Future<List<AthkarCategory>> fetchCategories() async {
    if (_categories != null) return _categories!;

    final json = await _api.getJson(
      ApiUrls.athkar,
      cacheOnly: true,
    ) as Map<String, dynamic>;

    return _categories = [
      for (final MapEntry(key: id, value: look) in _looks.entries)
        if (json[id] case final List items)
          AthkarCategory(
            id: id,
            title: look.$1,
            subtitle: look.$2,
            icon: look.$3,
            filter: look.$4,
            athkar: _flatten(items).map(_toDhikr).toList(),
          ),
    ];
  }

  /// One category by its id.
  Future<AthkarCategory> fetchCategory(String id) async {
    final all = await fetchCategories();
    return all.firstWhere((c) => c.id == id);
  }

  /// Some lists in the API contain other lists → make one flat list.
  static Iterable<Map<String, dynamic>> _flatten(List items) sync* {
    for (final item in items) {
      if (item is List) {
        yield* _flatten(item);
      } else if (item is Map<String, dynamic>) {
        yield item;
      }
    }
  }

  static Dhikr _toDhikr(Map<String, dynamic> item) {
    final reference = (item['reference'] as String? ?? '').trim();
    return Dhikr(
      text: (item['content'] as String).replaceAll(r'\n', ' ').trim(),
      source: reference.isEmpty ? 'حصن المسلم' : reference,
      repeat: int.tryParse('${item['count']}') ?? 1,
    );
  }
}
