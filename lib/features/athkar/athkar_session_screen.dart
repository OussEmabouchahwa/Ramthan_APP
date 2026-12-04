import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/messages.dart';
import '../../core/utils/text_scale.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/dhikr_counter.dart';
import '../../core/widgets/dot_progress.dart';
import 'data/athkar_models.dart';

/// 06 · One category of athkar — read each dhikr and count it.
class AthkarSessionScreen extends StatefulWidget {
  const AthkarSessionScreen({super.key, required this.category});

  final AthkarCategory category;

  @override
  State<AthkarSessionScreen> createState() => _AthkarSessionScreenState();
}

class _AthkarSessionScreenState extends State<AthkarSessionScreen> {
  int _index = 0; // current dhikr
  int _count = 0; // times said for the current dhikr
  double _textScale = 1;
  bool _finished = false;

  List<Dhikr> get _athkar => widget.category.athkar;
  Dhikr get _current => _athkar[_index];
  bool get _isLast => _index == _athkar.length - 1;

  /// Tap on the counter: +1, and go to the next dhikr when finished.
  void _onCount() {
    setState(() {
      _count++;
      if (_count < _current.repeat) return;
      if (_isLast) {
        _finish();
      } else {
        _goNext();
      }
    });
  }

  /// Last dhikr done → save it (once) and say it.
  void _finish() {
    if (_finished) return;
    _finished = true;
    progressRepository.markAthkarDone(widget.category.id, _athkar.length);
    showMessage(context, AthkarStrings.finished);
  }

  void _goNext() {
    if (_isLast) return;
    _index++;
    _count = 0;
  }

  void _reset() => setState(() => _count = 0);

  /// Cycles the text size: normal → big → bigger → normal.
  void _changeTextSize() {
    setState(() => _textScale = nextTextScale(_textScale));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final total = _athkar.length;
    final dhikr = _current;
    // Short dhikr in the big Amiri size; long ones (whole paragraphs) smaller.
    final sacred = dhikr.text.length <= 40
        ? AppTextStyles.sacredLarge
        : AppTextStyles.sacred;

    return AppPage(
      art: false,
      title: widget.category.title,
      actions: [
        IconButton(
          icon: const Icon(AppIcons.textSize),
          tooltip: AppStrings.textSize,
          onPressed: _changeTextSize,
        ),
      ],
      bottom: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg,
            vertical: AppSpace.sm,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                icon: const Icon(AppIcons.reset),
                label: const Text(AppStrings.reset),
                style: TextButton.styleFrom(foregroundColor: c.ink2),
                onPressed: _reset,
              ),
              TextButton.icon(
                icon: const Icon(AppIcons.next),
                iconAlignment: IconAlignment.end,
                label: const Text(AppStrings.next),
                onPressed: _isLast ? null : () => setState(_goNext),
              ),
            ],
          ),
        ),
      ),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpace.md,
          children: [
            Flexible(
              child: DotProgress(
                count: total,
                filled: _finished ? total : _index,
                showCurrent: !_finished,
                size: 8,
              ),
            ),
            Text(
              AthkarStrings.progress(_index + 1, total),
              style: AppTextStyles.tabular(AppTextStyles.bodySmall)
                  .copyWith(color: c.ink2),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.xxl),
        Text(
          dhikr.text,
          textAlign: TextAlign.center,
          style: sacred.copyWith(
            fontSize: sacred.fontSize! * _textScale,
            color: c.ink,
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        Text(
          '${AthkarStrings.times(dhikr.repeat)} · ${dhikr.source}',
          textAlign: TextAlign.center,
          style: AppTextStyles.body.copyWith(color: c.ink2),
        ),
        const SizedBox(height: AppSpace.xxxl),
        Center(
          child: DhikrCounter(
            // New dhikr → new counter (its "done" state starts again).
            key: ValueKey(_index),
            count: _count,
            total: dhikr.repeat,
            ofLabel: AthkarStrings.ofCount(dhikr.repeat),
            onTap: _onCount,
          ),
        ),
        const SizedBox(height: AppSpace.xl),
        Text(
          AthkarStrings.tapToCount,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySmall.copyWith(color: c.ink3),
        ),
      ],
    );
  }
}
