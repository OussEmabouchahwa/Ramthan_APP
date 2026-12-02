import 'package:flutter/material.dart';

import '../network/api_client.dart';
import '../theme/app_sizes.dart';
import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';
import 'app_button.dart';

/// Shows a loading spinner, then the data, or an error with a retry button.
/// Used by every page that loads something from the internet.
///
/// ```dart
/// AsyncView<List<Surah>>(
///   load: quranRepository.fetchSurahs,
///   builder: (context, surahs) => …,
/// )
/// ```
class AsyncView<T> extends StatefulWidget {
  const AsyncView({super.key, required this.load, required this.builder});

  /// Function that loads the data (called again on "retry").
  final Future<T> Function() load;

  /// Builds the UI once the data is here.
  final Widget Function(BuildContext context, T data) builder;

  @override
  State<AsyncView<T>> createState() => _AsyncViewState<T>();
}

class _AsyncViewState<T> extends State<AsyncView<T>> {
  late Future<T> _future = widget.load();

  void _retry() => setState(() => _future = widget.load());

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          final error = snapshot.error;
          return ErrorMessage(
            // Our own errors have a clear Arabic message; others don't.
            message: error is ApiException
                ? error.message
                : 'حدث خطأ غير متوقع. حاول مرة أخرى.',
            onRetry: _retry,
          );
        }
        if (!snapshot.hasData) return const LoadingIndicator();
        return widget.builder(context, snapshot.data as T);
      },
    );
  }
}

/// Centered spinner in the brand color.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpace.huge),
      child: Center(
        child: CircularProgressIndicator(color: context.colors.brand),
      ),
    );
  }
}

/// Error text + "إعادة المحاولة" button.
class ErrorMessage extends StatelessWidget {
  const ErrorMessage({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpace.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpace.md,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          AppButton(
            label: 'إعادة المحاولة',
            variant: AppButtonVariant.secondary,
            size: AppButtonSize.medium,
            expand: false,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
