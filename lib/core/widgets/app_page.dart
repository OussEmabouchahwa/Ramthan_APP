import 'package:flutter/material.dart';

import '../theme/app_sizes.dart';
import '../utils/screen_size.dart';

/// The base of every page:
///  - safe area (no content under the status bar)
///  - scrolls when the content is taller than the screen
///  - same left/right padding everywhere
///  - centered with a max width on tablets
///
///   AppPage(
///     header: LargeTopBar(title: '…'),
///     children: [ … ],
///   )
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.children,
    this.header,
    this.bottom,
    this.spacing = AppSpace.sm,
  });

  /// Stays fixed at the top (does not scroll).
  final Widget? header;

  /// Content of the page, from top to bottom.
  final List<Widget> children;

  /// Stays fixed at the bottom (e.g. the reading bar).
  final Widget? bottom;

  /// Space between the children.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final screen = context.screen;
    final horizontal = EdgeInsets.symmetric(horizontal: screen.pagePadding);

    Widget limitWidth(Widget child) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: ScreenSize.maxContentWidth),
        child: child,
      ),
    );

    return SafeArea(
      bottom: bottom == null,
      child: Column(
        children: [
          if (header != null)
            limitWidth(Padding(padding: horizontal, child: header)),
          Expanded(
            child: SingleChildScrollView(
              padding: horizontal.copyWith(
                top: AppSpace.xs,
                bottom: AppSpace.xxl,
              ),
              child: limitWidth(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: spacing,
                  children: children,
                ),
              ),
            ),
          ),
          ?bottom, // `?` = only added when it is not null
        ],
      ),
    );
  }
}
