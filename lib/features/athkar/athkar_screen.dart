import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/widgets/app_chip.dart';
import '../../core/widgets/app_list_tile.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/icon_box.dart';
import '../../core/widgets/status_marks.dart';
import '../../core/widgets/top_bars.dart';
import 'data/athkar_models.dart';

/// 05 · الأذكار
class AthkarScreen extends StatefulWidget {
  const AthkarScreen({super.key});

  @override
  State<AthkarScreen> createState() => _AthkarScreenState();
}

class _AthkarScreenState extends State<AthkarScreen> {
  AthkarFilter _filter = AthkarFilter.all;

  List<AthkarCategory> _visible(List<AthkarCategory> all) =>
      _filter == AthkarFilter.all
      ? all
      : all.where((a) => a.filter == _filter).toList();

  @override
  Widget build(BuildContext context) {
    return AppPage(
      header: const LargeTopBar(
        title: AthkarStrings.title,
        subtitle: AthkarStrings.subtitle,
      ),
      children: [
        // Filter chips (scroll sideways on small phones).
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: AppSpace.sm,
            children: [
              for (final filter in AthkarFilter.values)
                AppChip(
                  label: filter.label,
                  selected: filter == _filter,
                  onTap: () => setState(() => _filter = filter),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        AsyncView<List<AthkarCategory>>(
          load: athkarRepository.fetchCategories,
          builder: (context, all) => _CategoryList(categories: _visible(all)),
        ),
      ],
    );
  }
}

/// The categories, with ✓ on the ones finished today.
class _CategoryList extends StatelessWidget {
  const _CategoryList({required this.categories});

  final List<AthkarCategory> categories;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: progressRepository.progress,
      builder: (context, progress, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.sm,
        children: [
          for (final category in categories)
            AppListTile(
              leading: IconBox(icon: category.icon),
              title: category.title,
              subtitle: category.subtitle,
              trailing: doneOrChevron(
                done: progress.isAthkarDoneToday(category.id, DateTime.now()),
              ),
              onTap: () =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.athkarSession, arguments: category),
            ),
        ],
      ),
    );
  }
}
