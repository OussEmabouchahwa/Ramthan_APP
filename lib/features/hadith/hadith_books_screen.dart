import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_list_tile.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/icon_box.dart';
import '../../core/widgets/status_marks.dart';
import '../../core/widgets/top_bars.dart';
import 'data/hadith_repository.dart';

/// الأحاديث — list of the hadith books.
class HadithBooksScreen extends StatelessWidget {
  const HadithBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppPage(
        header: const CompactTopBar(title: HadithStrings.title),
        children: [
          for (final book in HadithRepository.books)
            AppListTile(
              leading: const IconBox(
                icon: AppIcons.hadith,
                tone: IconBoxTone.accent,
              ),
              title: book.name,
              subtitle: HadithStrings.hadithCount(
                formatNumber(book.hadithCount),
              ),
              trailing: const ChevronMark(),
              onTap: () =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.hadithBook, arguments: book),
            ),
        ],
      ),
    );
  }
}
