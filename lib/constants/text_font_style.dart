import 'package:flutter/material.dart';

abstract final class TextFontStyle {
  static TextStyle? title(BuildContext context) => Theme.of(
    context,
  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700);
  static TextStyle? body(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium;
}
