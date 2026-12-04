import 'package:flutter/material.dart';

/// Shows a short message at the bottom of the screen (styled by the theme).
///   showMessage(context, 'تم الحفظ');
void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
