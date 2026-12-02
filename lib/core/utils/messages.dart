import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';
import '../theme/theme_context.dart';

/// Shows a short message at the bottom of the screen.
///   showMessage(context, 'تم الحفظ');
void showMessage(BuildContext context, String text) {
  final c = context.colors;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: c.brand,
        behavior: SnackBarBehavior.floating,
        content: Text(
          text,
          style: AppTextStyles.body.copyWith(color: c.textOnBrand),
        ),
      ),
    );
}
