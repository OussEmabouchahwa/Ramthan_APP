import 'package:flutter/material.dart';

import '../theme/app_icons.dart';
import '../theme/app_sizes.dart';
import '../theme/theme_context.dart';
import '../utils/screen_size.dart';
import 'app_icon.dart';

/// One page of the app: a Material 3 small top app bar (kufi title and
/// an optional subtitle) and a scrolling column.
///
/// Children get the group margin (16 dp). Text blocks that need the
/// screen margin (24 dp) wrap themselves in [Inset].
/// Pushed pages get the back arrow automatically (it points right in RTL).
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    this.title,
    this.titleWidget,
    this.subtitle,
    this.actions = const [],
    required this.children,
    this.bottom,
    this.spacing = 0,
    this.art = true,
  });

  final String? title;
  final Widget? titleWidget; // instead of [title] (home wordmark)
  final String? subtitle;
  final List<Widget> actions;
  final List<Widget> children;
  final Widget? bottom; // stays under the scroll (reading bar)
  final double spacing;

  /// The moon and mosque behind the page (off on reading screens).
  final bool art;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final text = Theme.of(context).textTheme;
    final canPop = ModalRoute.of(context)?.canPop ?? false;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: canPop ? 4 : AppSpace.lg,
        toolbarHeight: subtitle == null ? 64 : 72,
        title:
            titleWidget ??
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: canPop
                      ? text.headlineMedium!.copyWith(fontSize: 22)
                      : null,
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: text.bodySmall!.copyWith(color: c.ink2),
                  ),
              ],
            ),
        actions: [
          ...actions,
          const SizedBox(width: AppSpace.xs),
        ],
      ),
      bottomNavigationBar: bottom,
      body: Stack(
        children: [
          if (art) const Positioned.fill(child: _PageArt()),
          SingleChildScrollView(
            // + the glass nav bar's height when the body runs under it.
            padding: EdgeInsets.fromLTRB(
              AppSpace.lg,
              AppSpace.xs,
              AppSpace.lg,
              AppSpace.xxl + MediaQuery.paddingOf(context).bottom,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: ScreenSize.maxContentWidth,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: spacing,
                  children: children,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Still art the glass cards blur: a gold moon high on one side and
/// the mosque low on the other. Faint, so text stays clear.
class _PageArt extends StatelessWidget {
  const _PageArt();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: Stack(
          children: [
            PositionedDirectional(
              top: 40,
              start: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: c.gold.withValues(alpha: 0.13),
                ),
              ),
            ),
            PositionedDirectional(
              bottom: 80,
              end: -20,
              child: SvgIcon(
                AppIcons.mosqueArt,
                size: 220,
                color: c.gold.withValues(alpha: 0.07),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Adds the extra 8 dp that turns the 16 dp group margin into the
/// 24 dp screen margin, for text blocks, chips and the prayer strip.
class Inset extends StatelessWidget {
  const Inset({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
    child: child,
  );
}

/// Section title above a group ("اليوم", "حديث اليوم"), with an
/// optional gold link at the end ("المزيد").
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.action, this.onAction});

  final String text;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = Theme.of(context).textTheme.titleMedium!;
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppSpace.sm,
        top: AppSpace.xl,
        bottom: AppSpace.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: style.copyWith(color: c.ink2, fontSize: 15),
            ),
          ),
          if (action != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                textStyle: style.copyWith(fontSize: 13),
              ),
              child: Text(action!),
            ),
        ],
      ),
    );
  }
}
