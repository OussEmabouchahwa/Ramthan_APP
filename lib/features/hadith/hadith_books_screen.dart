import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/list_group.dart';
import 'data/hadith_repository.dart';

/// الأحاديث — list of the hadith books.
class HadithBooksScreen extends StatelessWidget {
  const HadithBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: HadithStrings.title,
      subtitle: HadithStrings.subtitle,
      children: [
        ListGroup(
          children: [
            for (final book in HadithRepository.books)
              ListTile(
                leading: const ListLead(icon: Icon(AppIcons.hadith)),
                title: Text(book.name),
                subtitle: Text(
                  HadithStrings.hadithCount(formatNumber(book.hadithCount)),
                ),
                trailing: const ListChevron(),
                onTap: () => Navigator.of(
                  context,
                ).pushNamed(AppRoutes.hadithBook, arguments: book),
              ),
          ],
        ),
      ],
    );
  }
}
