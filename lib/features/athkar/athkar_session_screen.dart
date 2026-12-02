import 'package:flutter/material.dart';

import '../../app/services.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_context.dart';
import '../../core/utils/messages.dart';
import '../../core/utils/text_scale.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/app_progress_bar.dart';
import '../../core/widgets/circle_icon_button.dart';
import '../../core/widgets/top_bars.dart';
import 'data/athkar_models.dart';
import 'widgets/dhikr_card.dart';
import 'widgets/tasbih_counter.dart';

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

    return Scaffold(
      body: AppPage(
        spacing: AppSpace.md,
        header: CompactTopBar(
          title: widget.category.title,
          action: CircleIconButton(
            icon: AppIcons.textSize,
            style: CircleIconButtonStyle.ghost,
            onPressed: _changeTextSize,
          ),
        ),
        children: [
          const SizedBox(height: AppSpace.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  AthkarStrings.progress(_index + 1, total),
                  style: AppTextStyles.label.copyWith(color: c.textSecondary),
                ),
              ),
              AppProgressBar(value: (_finished ? total : _index) / total),
            ],
          ),
          // The previous dhikr (finished) is shown above the current one.
          if (_index > 0)
            DhikrCard(
              dhikr: _athkar[_index - 1],
              done: true,
              textScale: _textScale,
            ),
          DhikrCard(
            dhikr: _current,
            done: false,
            count: _count,
            textScale: _textScale,
          ),
          const SizedBox(height: AppSpace.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppButton(
                label: AppStrings.next,
                icon: AppIcons.chevronLeft,
                variant: AppButtonVariant.ghost,
                size: AppButtonSize.medium,
                expand: false,
                onPressed: _isLast ? null : () => setState(_goNext),
              ),
              TasbihCounter(count: _count, onTap: _onCount),
              AppButton(
                label: AppStrings.reset,
                icon: AppIcons.reset,
                variant: AppButtonVariant.ghost,
                size: AppButtonSize.medium,
                expand: false,
                onPressed: _reset,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
